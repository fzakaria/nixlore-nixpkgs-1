From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromaprint: disable trivialautovarinit hardening flag
Date: Mon, 09 Jun 2025 22:21:01 +0000
Message-ID: <415431.patch.ff451b32d5de@nixpkgs.nixlore.dev>
In-Reply-To: <415431@nixpkgs.nixlore.dev>
References: <415431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415431/commits/ff451b32d5de800ad5e29ecd69e9fa439154bc9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3bf9811986d255fad07f738bea5ba5b949de915)
---
 pkgs/by-name/ch/chromaprint/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 73175713bbe9..3f56672f23ae 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
       zlib
     ];
 
+  # with trivialautovarinit enabled can produce an empty .pc file
+  hardeningDisable = [ "trivialautovarinit" ];
+
   cmakeFlags = [
     (lib.cmakeBool "BUILD_EXAMPLES" withExamples)
     (lib.cmakeBool "BUILD_TOOLS" withTools)
