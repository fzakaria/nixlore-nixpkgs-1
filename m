From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freetds: replace lib.optional with lib.optionals
Date: Tue, 15 Jul 2025 13:22:35 +0000
Message-ID: <425423.patch.9cef2a0c0c96@nixpkgs.nixlore.dev>
In-Reply-To: <425423@nixpkgs.nixlore.dev>
References: <425423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425423/commits/9cef2a0c0c961351fc31d8937a2994d2ee06fe73
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetds/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freetds/package.nix b/pkgs/by-name/fr/freetds/package.nix
index 9a01adc25221..f33aeec0c703 100644
--- a/pkgs/by-name/fr/freetds/package.nix
+++ b/pkgs/by-name/fr/freetds/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     openssl
-  ] ++ lib.optional odbcSupport unixODBC;
+  ] ++ lib.optionals odbcSupport [ unixODBC ];
 
   nativeBuildInputs = [
     autoreconfHook
