From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] feat: Implement feature name backward compatibility
Date: Fri, 26 Jan 2024 21:24:20 +0000
Message-ID: <284107.patch.8fa90c0c2096@nixpkgs.nixlore.dev>
In-Reply-To: <284107@nixpkgs.nixlore.dev>
References: <284107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284107/commits/8fa90c0c2096c25462fc6952935e64cf26cf5761
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 experimental.nix | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 experimental.nix

diff --git a/experimental.nix b/experimental.nix
new file mode 100644
index 000000000000..33af09530517
--- /dev/null
+++ b/experimental.nix
@@ -0,0 +1,46 @@
+let
+  nixpkgs = import ./. {};
+  inherit (nixpkgs) lib;
+
+  # TODO: Automate it.
+  BACKWARD = {
+    with_alsa = [ "alsaSupport" "withAlsa" ];
+  };
+  FORWARD = {
+    alsaSupport = "with_alsa";
+    withAlsa = "with_alsa";
+  };
+
+  victim = nixpkgs.cmus.override;
+
+  oldArgs = lib.functionArgs victim;
+
+  # Since we don't know what was the original deprecated name used by the
+  # package (if any, really), we have to extend original signature with all
+  # known deprecated names.
+  #
+  # Which means that if before it had "alsaSupport", now override can also be
+  # called with "withAlsa". And let's not bring what will happen if somebody
+  # provides both. Goal is to keep old code working, not preventing user from
+  # defying warnings and doing something stupid.
+  mkExtraArgs = name: value:
+    if lib.hasAttr name BACKWARD
+    then map (n: { name = n; value = value; }) (lib.getAttr name BACKWARD)
+    else [];
+
+  patch = builtins.listToAttrs (builtins.concatLists (lib.mapAttrsToList mkExtraArgs oldArgs));
+  newArgs = oldArgs // patch;
+
+  newFunctor = args':
+    let f = name: value:
+            let renamed = lib.getAttr name FORWARD;
+                warning = "Feature parameter '" + name + "' is deprecated in favor of '" + renamed + "'.";
+            in if lib.hasAttr name FORWARD && lib.hasAttr (lib.getAttr name FORWARD) BACKWARD
+            then lib.warn warning { name = renamed; inherit value; }
+            else { inherit name value; };
+        args = if builtins.isAttrs args' then builtins.listToAttrs (lib.mapAttrsToList f args') else args';
+    in victim args;
+in {
+  cmus2 = newFunctor { with_alsa = false; };
+  cmus3 = newFunctor { alsaSupport = false; };
+}
