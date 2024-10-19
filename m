From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kunifiedpush: unstable -> 1.0.0, enable by default on Plasma 6
Date: Sat, 19 Oct 2024 17:57:13 +0000
Message-ID: <349830.patch.8ac75ddb6f41@nixpkgs.nixlore.dev>
In-Reply-To: <349830@nixpkgs.nixlore.dev>
References: <349830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349830/commits/8ac75ddb6f41ae59ef1bc422e49ad0b17d586250
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/desktop-managers/plasma6.nix |  1 +
 pkgs/kde/misc/kunifiedpush/default.nix            | 15 ++++++---------
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index eca4862b16f1..890bda68e77c 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -79,6 +79,7 @@ in {
         kio-fuse # fuse interface for KIO
         kpackage # provides kpackagetool tool
         kservice # provides kbuildsycoca6 tool
+        kunifiedpush # provides a background service and a KCM
         kwallet # provides helper service
         kwallet-pam # provides helper service
         kwalletmanager # provides KCMs and stuff
diff --git a/pkgs/kde/misc/kunifiedpush/default.nix b/pkgs/kde/misc/kunifiedpush/default.nix
index 5e9ac62a9732..6585f47b6680 100644
--- a/pkgs/kde/misc/kunifiedpush/default.nix
+++ b/pkgs/kde/misc/kunifiedpush/default.nix
@@ -1,21 +1,18 @@
 {
   lib,
   mkKdeDerivation,
-  fetchFromGitLab,
+  fetchurl,
   qtwebsockets,
   kdeclarative,
   kpackage,
 }:
-mkKdeDerivation {
+mkKdeDerivation rec {
   pname = "kunifiedpush";
-  version = "unstable-2024-02-19";
+  version = "1.0.0";
 
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "libraries";
-    repo = "kunifiedpush";
-    rev = "b89a31fb4f333a4e5d6c475a030147c8bdcffec6";
-    hash = "sha256-bhlsEP7cLuA6Rj6nrpp5iC3uolc02twNMLsWl+d/BXo=";
+  src = fetchurl {
+    url = "mirror://kde/stable/kunifiedpush/kunifiedpush-${version}.tar.xz";
+    sha256 = "sha256-Ld66ITBtAwcRTsUKLDgVnsYjWfn8bN1Y2jCjafvVUM8=";
   };
 
   extraBuildInputs = [
