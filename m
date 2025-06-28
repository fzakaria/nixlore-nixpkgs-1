From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socklog: set __darwinAllowLocalNetworking
Date: Sat, 28 Jun 2025 07:53:25 +0000
Message-ID: <420711.patch.08c1ec985358@nixpkgs.nixlore.dev>
In-Reply-To: <420711@nixpkgs.nixlore.dev>
References: <420711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420711/commits/08c1ec985358e4e0b383c499d32a64fad3e7f905
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38b0ac9a142e04cba7148b4e631696797599fb6a)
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
