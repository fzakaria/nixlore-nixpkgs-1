From: "linnnus" <linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Fri, 16 May 2025 21:58:44 +0000
Message-ID: <360426.c2887744351@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2887744351
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about just running the command below. Note that `!`since `grep -q` makes `$?` mean "we found an issue".
```sh
! systemd-analyze verify ... |& grep --quiet --fixed-strings 'Found ordering cycle'
```
This would avoid "false" (i.e. not related to ordering issues) positives like the one from your second edit.

---

Here's what I think that would look like. Haven't tested though.

patch of implementation attempt using grepping for detecting ordering cycles
```patch
diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 8249c4c4f..7d979af0e 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -358,6 +358,7 @@ rec {
       upstreamWants,
       packages ? cfg.packages,
       package ? cfg.package,
+      verify ? false,
     }:
     let
       typeDir =
@@ -531,6 +533,21 @@ rec {

           ln -s ../remote-fs.target $out/multi-user.target.wants/
         ''}
+
+        echo HALÅ ER DER NOGEN HJEMME
+        echo HALÅ ER DER NOGEN HJEMME '>:)' >&2
+        ${optionalString verify ''
+          systemd_analyze_output="$(${package}/bin/systemd-analyze verify --man=no --recursive-errors=yes $out/${cfg.defaultUnit} 2>&1 || true)"
+          if  grep --quiet --fixed-strings 'Found ordering cycle' <<<"$systemd_analyze_output"; then
+            echo "Ordering cycle detected! Review the following output for messages about ordering cycles."
+            echo "You can safely ignore other error messages (e.g. about missing executables) as they may be a side-effect of the weird way we run systemd-analyze here..."
+            echo "====="
+            echo "$systemd_analyze_output"
+            echo "====="
+            exit 1
+          fi
+          unset systemd_analyze_output
+        ''}
       ''; # */

   makeJobScript =
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 6ac7ff073..64d1fff4a 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -254,6 +254,13 @@ in
       '';
     };

+    verifyDefaultTarget = mkEnableOption "" // {
+      description = ''
+        Whether to run `systemd-analyze verify` on *default.target*.
+        Enabling this will fail the build if the default target contains circular dependencies or similar errors.
+      '';
+    };
+
     units = mkOption {
       description = "Definition of systemd units; see {manpage}`systemd.unit(5)`.";
       default = { };
@@ -635,6 +642,7 @@ in
           units = enabledUnits;
           upstreamUnits = enabledUpstreamSystemUnits;
           upstreamWants = upstreamSystemWants;
+          verify = cfg.verifyDefaultTarget;
         };

         "systemd/system.conf".text = ''
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 65caee745..1c2875f4c 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -94,6 +94,7 @@ let
     type = "initrd";
     units = enabledUnits;
     upstreamUnits = enabledUpstreamUnits;
+    verify = cfg.verifyDefaultTarget;
     inherit upstreamWants;
     inherit (cfg) packages package;
   };
```
