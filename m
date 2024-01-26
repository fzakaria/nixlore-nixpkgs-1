From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] feat: Move renaming rules into separate json file
Date: Fri, 26 Jan 2024 21:24:23 +0000
Message-ID: <284107.patch.3f655e709f3e@nixpkgs.nixlore.dev>
In-Reply-To: <284107@nixpkgs.nixlore.dev>
References: <284107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284107/commits/3f655e709f3ea1fb909aa907fb24e1b4c5d5894c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/rfc0169.json |  6 ++++++
 lib/rfc_0169.nix | 12 ++++--------
 2 files changed, 10 insertions(+), 8 deletions(-)
 create mode 100644 lib/rfc0169.json

diff --git a/lib/rfc0169.json b/lib/rfc0169.json
new file mode 100644
index 000000000000..6da71702c1f5
--- /dev/null
+++ b/lib/rfc0169.json
@@ -0,0 +1,6 @@
+{
+  "with_alsa": [
+    "alsaSupport",
+    "withAlsa"
+  ]
+}
diff --git a/lib/rfc_0169.nix b/lib/rfc_0169.nix
index 1a0a2805f674..861bd0d58173 100644
--- a/lib/rfc_0169.nix
+++ b/lib/rfc_0169.nix
@@ -1,14 +1,10 @@
 { lib }:
 let
   inherit (lib) functionArgs isAttrs getAttr hasAttr mapAttrsToList warn;
-  # TODO: Automate it.
-  BACKWARD = {
-    with_alsa = [ "alsaSupport" "withAlsa" ];
-  };
-  FORWARD = {
-    alsaSupport = "with_alsa";
-    withAlsa = "with_alsa";
-  };
+
+  BACKWARD = builtins.fromJSON (builtins.readFile ./rfc0169.json);
+  FORWARD = builtins.listToAttrs (builtins.concatLists (mapAttrsToList (n: map (x: { name = x; value = n; })) BACKWARD));
+
   # Since we don't know what was the original deprecated name used by the
   # package (if any, really), we have to extend original signature with all
   # known deprecated names.
