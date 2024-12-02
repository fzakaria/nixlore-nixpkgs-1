From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gepetto-gui: expose version and pname
Date: Mon, 02 Dec 2024 23:20:28 +0000
Message-ID: <361250.patch.56dcfcd9b4f2@nixpkgs.nixlore.dev>
In-Reply-To: <361250@nixpkgs.nixlore.dev>
References: <361250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361250/commits/56dcfcd9b4f265a32bc98198e0830d264bbd6085
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gepetto-viewer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ge/gepetto-viewer/package.nix b/pkgs/by-name/ge/gepetto-viewer/package.nix
index 9abddf1ac581..0270c84daca2 100644
--- a/pkgs/by-name/ge/gepetto-viewer/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer/package.nix
@@ -93,6 +93,8 @@ let
       plugins:
       runCommand "gepetto-gui"
         {
+          inherit (finalAttrs) version;
+          pname = "gepetto-gui";
           meta = {
             # can't just "inherit (gepetto-viewer) meta;" because:
             # error: derivation '/nix/store/…-gepetto-gui.drv' does not have wanted outputs 'bin'
