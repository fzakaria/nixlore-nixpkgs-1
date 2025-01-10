From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] indicator-application-gtk3: fix cross build
Date: Fri, 10 Jan 2025 22:09:17 +0000
Message-ID: <372764.patch.72b990e99fe1@nixpkgs.nixlore.dev>
In-Reply-To: <372764@nixpkgs.nixlore.dev>
References: <372764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372764/commits/72b990e99fe18417594edb9d46898bc2b769d6c6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/indicator-application/gtk3.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/indicator-application/gtk3.nix b/pkgs/development/libraries/indicator-application/gtk3.nix
index d61baaacb77b..2b46041ae642 100644
--- a/pkgs/development/libraries/indicator-application/gtk3.nix
+++ b/pkgs/development/libraries/indicator-application/gtk3.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    dbus-glib # dbus-binding-tool
   ];
 
   buildInputs = [
