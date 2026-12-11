From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tnat64: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:26:56 +0000
Message-ID: <601013.patch.359abe944875@nixpkgs.nixlore.dev>
In-Reply-To: <601013@nixpkgs.nixlore.dev>
References: <601013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601013/commits/359abe9448754b9bebc7de85a6ebc1be9a82c01f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tn/tnat64/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tn/tnat64/package.nix b/pkgs/by-name/tn/tnat64/package.nix
index 9c5eb59c524b..62f6980bed43 100644
--- a/pkgs/by-name/tn/tnat64/package.nix
+++ b/pkgs/by-name/tn/tnat64/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,7 +18,11 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   configureFlags = [ "--libdir=$(out)/lib" ];
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ autoreconfHook ];
+  # Shebang of tnat64
+  buildInputs = [ bashNonInteractive ];
 
   meta = {
     description = "IPv4 to IPv6 interceptor";
