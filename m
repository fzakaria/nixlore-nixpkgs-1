From: "Bjarne" <14915246+DasenB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: 5.71 -> 5.72
Date: Sun, 04 Feb 2024 11:47:14 +0000
Message-ID: <286260.patch.c9f946fc2488@nixpkgs.nixlore.dev>
In-Reply-To: <286260@nixpkgs.nixlore.dev>
References: <286260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286260/commits/c9f946fc2488b4c4382de751a987eb928c836d26
X-GitHub-Login: DasenB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update bluez to latest release.
`python3.pkgs.pygments` was added to `nativeBuildInputs` as it now seems to be required to build bluez.
---
 pkgs/by-name/bl/bluez/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 4704ecd07896..2591a5ccecb4 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bluez";
-  version = "5.71";
+  version = "5.72";
 
   src = fetchurl {
     url = "mirror://kernel/linux/bluetooth/bluez-${finalAttrs.version}.tar.xz";
-    hash = "sha256-uCjUGMk87R9Vthb7VILPAVN0QL+zT72hpWTz7OlHNdg=";
+    hash = "sha256-SZ1/o0WplsG7ZQ9cZ0nh2SkRH6bs4L4OmGh/7mEkU24=";
   };
 
   buildInputs = [
@@ -42,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     docutils
     pkg-config
     python3.pkgs.wrapPython
+    python3.pkgs.pygments
   ];
 
   outputs = [ "out" "dev" "test" ];
