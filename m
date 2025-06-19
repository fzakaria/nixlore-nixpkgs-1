From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socklog: set __darwinAllowLocalNetworking
Date: Thu, 19 Jun 2025 19:18:49 +0000
Message-ID: <418239.patch.38b0ac9a142e@nixpkgs.nixlore.dev>
In-Reply-To: <418239@nixpkgs.nixlore.dev>
References: <418239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418239/commits/38b0ac9a142e04cba7148b4e631696797599fb6a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/socklog/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/socklog/package.nix b/pkgs/by-name/so/socklog/package.nix
index 868bbca5aa5c..dd47ebfd69ce 100644
--- a/pkgs/by-name/so/socklog/package.nix
+++ b/pkgs/by-name/so/socklog/package.nix
@@ -50,6 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Needed for tests
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "System and kernel logging services";
     homepage = "https://smarden.org/socklog/";
