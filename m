From: "Boris Petrov" <boris.v.petrov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klevernotes: init at 1.0.0
Date: Tue, 17 Sep 2024 21:14:44 +0000
Message-ID: <342645.patch.64084c1de336@nixpkgs.nixlore.dev>
In-Reply-To: <342645@nixpkgs.nixlore.dev>
References: <342645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342645/commits/64084c1de3366de080d7e83590f198116a6cd810
X-GitHub-Login: Iorvethe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix                  |  1 +
 pkgs/kde/misc/klevernotes/default.nix | 38 +++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/kde/misc/klevernotes/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index 81874617f70a..8019e64ea588 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -63,6 +63,7 @@
       kirigami-addons = self.callPackage ./misc/kirigami-addons {};
       kio-extras-kf5 = self.callPackage ./misc/kio-extras-kf5 {};
       kio-fuse = self.callPackage ./misc/kio-fuse {};
+      klevernotes = self.callPackage ./misc/klevernotes {};
       ktextaddons = self.callPackage ./misc/ktextaddons {};
       kunifiedpush = self.callPackage ./misc/kunifiedpush {};
       kup = self.callPackage ./misc/kup {};
diff --git a/pkgs/kde/misc/klevernotes/default.nix b/pkgs/kde/misc/klevernotes/default.nix
new file mode 100644
index 000000000000..3998a5a940da
--- /dev/null
+++ b/pkgs/kde/misc/klevernotes/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+  qtsvg,
+  qtwebengine,
+}:
+mkKdeDerivation rec {
+  pname = "klevernotes";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/klevernotes/${version}/klevernotes-${version}.tar.xz";
+    hash = "sha256-9nXOaa2/DyJO3nXGbnvPaYjXFrVoAgx52th67l5geOU=";
+  };
+
+  extraBuildInputs = [
+    qtsvg
+    qtwebengine
+  ];
+
+  meta.license = with lib.licenses; [
+    bsd3
+    cc-by-sa-40
+    cc0
+    # TODO: add FSFAP license
+    gpl2Plus
+    gpl3Only
+    gpl3Plus
+    lgpl2Only
+    lgpl2Plus
+    lgpl21Only
+    lgpl21Plus
+    lgpl3Only
+    lgpl3Plus
+    mit
+  ];
+}
