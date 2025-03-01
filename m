From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cryptsetup: buildInputs -> propagatedBuildInputs
Date: Sat, 01 Mar 2025 23:54:01 +0000
Message-ID: <386257.patch.638bd0c219a4@nixpkgs.nixlore.dev>
In-Reply-To: <386257@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257/commits/638bd0c219a41206a7bd6dd48dad2e6f7e25c47b
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

util-linux has a runtime dependency on these, so propagate them.
---
 pkgs/by-name/cr/cryptsetup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 8c35acda3e72..0483c3f33185 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     ++ (lib.mapAttrsToList (lib.flip lib.enableFeature)) programs;
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals rebuildMan [ asciidoctor ];
-  buildInputs = [
+  propagatedBuildInputs = [
     lvm2
     json_c
     openssl
