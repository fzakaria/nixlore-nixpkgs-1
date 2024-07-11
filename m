From: "Alexander Fuchs" <alex.fu27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.kommit: init at 1.6.0
Date: Thu, 11 Jul 2024 14:17:47 +0000
Message-ID: <326325.patch.57fd27dd659a@nixpkgs.nixlore.dev>
In-Reply-To: <326325@nixpkgs.nixlore.dev>
References: <326325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326325/commits/57fd27dd659a03dd62b03b393e36eb902330f1f7
X-GitHub-Login: alex-fu27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/default.nix             |  1 +
 pkgs/kde/misc/kommit/default.nix | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/kde/misc/kommit/default.nix

diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
index f0938a1b6882..a08a5e9d579f 100644
--- a/pkgs/kde/default.nix
+++ b/pkgs/kde/default.nix
@@ -66,6 +66,7 @@
       kirigami-addons = self.callPackage ./misc/kirigami-addons {};
       kio-extras-kf5 = self.callPackage ./misc/kio-extras-kf5 {};
       kio-fuse = self.callPackage ./misc/kio-fuse {};
+      kommit = self.callPackage ./misc/kommit {};
       ktextaddons = self.callPackage ./misc/ktextaddons {};
       kunifiedpush = self.callPackage ./misc/kunifiedpush {};
       kweathercore = self.callPackage ./misc/kweathercore {};
diff --git a/pkgs/kde/misc/kommit/default.nix b/pkgs/kde/misc/kommit/default.nix
new file mode 100644
index 000000000000..dfe49e56a7db
--- /dev/null
+++ b/pkgs/kde/misc/kommit/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  mkKdeDerivation,
+  fetchurl,
+  pkg-config,
+  libgit2,
+}:
+mkKdeDerivation rec {
+  pname = "kommit";
+  version = "1.6.0";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/${pname}/${pname}-${version}.tar.xz";
+    hash = "sha256-rDDrXxqMQDXGSZ0nMl1JkSGsLeez04HKyw3XQn+0UCU=";
+  };
+
+  extraNativeBuildInputs = [ pkg-config ];
+  extraBuildInputs = [ libgit2 ];
+
+  meta.license = [ lib.licenses.gpl3Only ];
+}
