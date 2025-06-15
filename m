From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libavif: avoid dev dependencies for depending binaries
Date: Sun, 15 Jun 2025 22:46:06 +0000
Message-ID: <417080.patch.16cfdb239668@nixpkgs.nixlore.dev>
In-Reply-To: <417080@nixpkgs.nixlore.dev>
References: <417080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417080/commits/16cfdb239668fff30c933759ee456892903d8fd3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libavif/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libavif/package.nix b/pkgs/by-name/li/libavif/package.nix
index 79640fb74d30..6be508c96a65 100644
--- a/pkgs/by-name/li/libavif/package.nix
+++ b/pkgs/by-name/li/libavif/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation rec {
   pname = "libavif";
   version = "1.2.1";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "AOMediaCodec";
     repo = "libavif";
