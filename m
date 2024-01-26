From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] feat: Add rfc0169 renaming logic into lib/
Date: Fri, 26 Jan 2024 21:24:21 +0000
Message-ID: <284107.patch.a83ae11bbe94@nixpkgs.nixlore.dev>
In-Reply-To: <284107@nixpkgs.nixlore.dev>
References: <284107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284107/commits/a83ae11bbe945aa9e2b0ca1e4c0e27ed7a342ed0
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 experimental.nix | 46 ++++------------------------------------------
 lib/default.nix  |  2 ++
 lib/rfc_0169.nix | 40 ++++++++++++++++++++++++++++++++++++++++
 3 files changed, 46 insertions(+), 42 deletions(-)
 create mode 100644 lib/rfc_0169.nix

diff --git a/experimental.nix b/experimental.nix
index 33af09530517..ba2580c3ebab 100644
--- a/experimental.nix
+++ b/experimental.nix
@@ -1,46 +1,8 @@
 let
   nixpkgs = import ./. {};
-  inherit (nixpkgs) lib;
-
-  # TODO: Automate it.
-  BACKWARD = {
-    with_alsa = [ "alsaSupport" "withAlsa" ];
-  };
-  FORWARD = {
-    alsaSupport = "with_alsa";
-    withAlsa = "with_alsa";
-  };
-
-  victim = nixpkgs.cmus.override;
-
-  oldArgs = lib.functionArgs victim;
-
-  # Since we don't know what was the original deprecated name used by the
-  # package (if any, really), we have to extend original signature with all
-  # known deprecated names.
-  #
-  # Which means that if before it had "alsaSupport", now override can also be
-  # called with "withAlsa". And let's not bring what will happen if somebody
-  # provides both. Goal is to keep old code working, not preventing user from
-  # defying warnings and doing something stupid.
-  mkExtraArgs = name: value:
-    if lib.hasAttr name BACKWARD
-    then map (n: { name = n; value = value; }) (lib.getAttr name BACKWARD)
-    else [];
-
-  patch = builtins.listToAttrs (builtins.concatLists (lib.mapAttrsToList mkExtraArgs oldArgs));
-  newArgs = oldArgs // patch;
-
-  newFunctor = args':
-    let f = name: value:
-            let renamed = lib.getAttr name FORWARD;
-                warning = "Feature parameter '" + name + "' is deprecated in favor of '" + renamed + "'.";
-            in if lib.hasAttr name FORWARD && lib.hasAttr (lib.getAttr name FORWARD) BACKWARD
-            then lib.warn warning { name = renamed; inherit value; }
-            else { inherit name value; };
-        args = if builtins.isAttrs args' then builtins.listToAttrs (lib.mapAttrsToList f args') else args';
-    in victim args;
+  inherit (nixpkgs) cmus;
+  inherit (nixpkgs.lib) rfc0169Renamed;
 in {
-  cmus2 = newFunctor { with_alsa = false; };
-  cmus3 = newFunctor { alsaSupport = false; };
+  cmus2 = (rfc0169Renamed cmus.override) { with_alsa = false; };
+  cmus3 = (rfc0169Renamed cmus.override) { alsaSupport = false; };
 }
diff --git a/lib/default.nix b/lib/default.nix
index f6c94ae91634..16630a851e31 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -63,6 +63,7 @@ let
 
     # linux kernel configuration
     kernel = callLibs ./kernel.nix;
+    rfc_0169 = callLibs ./rfc_0169.nix;
 
     inherit (builtins) add addErrorContext attrNames concatLists
       deepSeq elem elemAt filter genericClosure genList getAttr
@@ -166,5 +167,6 @@ let
       nixType imap;
     inherit (self.versions)
       splitVersion;
+    inherit (self.rfc_0169) rfc0169Renamed;
   });
 in lib
diff --git a/lib/rfc_0169.nix b/lib/rfc_0169.nix
new file mode 100644
index 000000000000..1a0a2805f674
--- /dev/null
+++ b/lib/rfc_0169.nix
@@ -0,0 +1,40 @@
+{ lib }:
+let
+  inherit (lib) functionArgs isAttrs getAttr hasAttr mapAttrsToList warn;
+  # TODO: Automate it.
+  BACKWARD = {
+    with_alsa = [ "alsaSupport" "withAlsa" ];
+  };
+  FORWARD = {
+    alsaSupport = "with_alsa";
+    withAlsa = "with_alsa";
+  };
+  # Since we don't know what was the original deprecated name used by the
+  # package (if any, really), we have to extend original signature with all
+  # known deprecated names.
+  #
+  # Which means that if before it had "alsaSupport", now override can also be
+  # called with "withAlsa". And let's not bring what will happen if somebody
+  # provides both. Goal is to keep old code working, not preventing user from
+  # defying warnings and doing something stupid.
+  mkExtraArgs = name: value:
+    if hasAttr name BACKWARD
+    then map (n: { name = n; value = value; }) (getAttr name BACKWARD)
+    else [];
+  renamePair = name: value:
+    let renamed = lib.getAttr name FORWARD;
+        warning = "Feature parameter '" + name + "' is deprecated in favor of '" + renamed + "'.";
+    in if hasAttr name FORWARD && hasAttr (getAttr name FORWARD) BACKWARD
+    then warn warning { name = renamed; inherit value; }
+    else { inherit name value; };
+in {
+  rfc0169Renamed = functor:
+    let oldArgs = functionArgs functor;
+        patch = builtins.listToAttrs (builtins.concatLists (mapAttrsToList mkExtraArgs oldArgs));
+    in if patch == {}
+       then functor # nothing to do.
+       else args': functor (if isAttrs args' then builtins.listToAttrs (mapAttrsToList renamePair args') else args');
+}
+
+
+
