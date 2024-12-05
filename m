From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd dependency cycles should be able to cause a build failure
Date: Thu, 05 Dec 2024 23:53:32 +0000
Message-ID: <360426.c2521747129@nixpkgs.nixlore.dev>
In-Reply-To: <360426@nixpkgs.nixlore.dev>
References: <360426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360426#issuecomment-2521747129
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to have a go at it, although I'm not sure I plugged it into a reasonable place.
However I am running into problems with systemd tooling.
Just leaving this here in case someone wants to pick it up.

patch of an implementation attempt
```patch
diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 39961f0f25d5..20625e85aa82 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -252,7 +252,7 @@ in rec {
         (if isList value then value else [value]))
         as));
 
-  generateUnits = { allowCollisions ? true, type, units, upstreamUnits, upstreamWants, packages ? cfg.packages, package ? cfg.package }:
+  generateUnits = { allowCollisions ? true, verify ? false, type, units, upstreamUnits, upstreamWants, packages ? cfg.packages, package ? cfg.package }:
     let
       typeDir = ({
         system = "system";
@@ -390,6 +390,11 @@ in rec {
 
         ln -s ../remote-fs.target $out/multi-user.target.wants/
       ''}
+
+      ${optionalString verify ''
+        SYSTEMD_LOG_LEVEL=debug ${package}/bin/systemd-analyze verify --no-pager --man=no --recursive-errors=yes $out/${cfg.defaultUnit}
+        echo $?
+      ''}
     ''; # */
 
   makeJobScript = { name, text, enableStrictShellChecks }:
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9260bc22b13e..a1471baffea5 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -200,6 +200,13 @@ in
 
     enableStrictShellChecks = mkEnableOption "" // { description = "Whether to run shellcheck on the generated scripts for systemd units."; };
 
+    verifyDefaultTarget = lib.mkEnableOption "" // {
+      description = ''
+        Whether to run `systemd-analyze verify` on *default.target*.
+        Enabling this will fail the build if the default target contains circular dependencies or similar errors.
+      '';
+    };
+
     units = mkOption {
       description = "Definition of systemd units; see {manpage}`systemd.unit(5)`.";
       default = {};
@@ -533,6 +540,7 @@ in
     in ({
       "systemd/system".source = generateUnits {
         type = "system";
+        verify = cfg.verifyDefaultTarget;
         units = enabledUnits;
         upstreamUnits = enabledUpstreamSystemUnits;
         upstreamWants = upstreamSystemWants;
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 572c6558ac96..a44b33e9f8b8 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -83,6 +83,7 @@ let
 
   stage1Units = generateUnits {
     type = "initrd";
+    verify = cfg.verifyDefaultTarget;
     units = enabledUnits;
     upstreamUnits = enabledUpstreamUnits;
     inherit upstreamWants;
@@ -134,6 +135,16 @@ in {
       '';
     };
 
+    verifyDefaultTarget = lib.mkOption {
+      type = lib.types.bool;
+      default = config.systemd.verifyDefaultTarget;
+      defaultText = lib.literalExpression "config.systemd.verifyDefaultTarget";
+      description = ''
+        Whether to run `systemd-analyze verify` on *default.target*.
+        Enabling this will fail the build if the default target contains circular dependencies or similar errors.
+      '';
+    };
+
     package = lib.mkOption {
       type = lib.types.package;
       default = config.systemd.package;
```
While the above patch invokes the analyzer properly it does not actually err out.
I can clearly see the build printing the analyze output, however I can also see it printing a `0` at the very end (i.e. the temporary echo for testing the exit code).

So despite there being several errors (in bold yellow and red), it does not actually fail, despite `--recursive-errors=yes` which is supposed to make this fatal:
```text
system-units> a.service: Found ordering cycle on b.service/start
system-units> a.service: Found dependency on c.service/start
system-units> a.service: Found dependency on a.service/start
system-units> a.service: Job b.service/start deleted to break ordering cycle starting with a.service/start
system-units> Failed to add a watch for /run/systemd/ask-password: No such file or directory
```
(yes, the latter error would be something I'd have yet to fix, but either way this *should* err, but doesn't)
