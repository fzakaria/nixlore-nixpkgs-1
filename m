From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gitstatus: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:22:06 +0000
Message-ID: <601098.patch.e53acf72d2f6@nixpkgs.nixlore.dev>
In-Reply-To: <601098@nixpkgs.nixlore.dev>
References: <601098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601098/commits/e53acf72d2f68575e50562b9b52cc07ab4234088
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitstatus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gi/gitstatus/package.nix b/pkgs/by-name/gi/gitstatus/package.nix
index c38c8aae4bfb..1afb157bdfdc 100644
--- a/pkgs/by-name/gi/gitstatus/package.nix
+++ b/pkgs/by-name/gi/gitstatus/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   gitMinimal,
   zsh,
   zlib,
@@ -31,7 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional stdenv.hostPlatform.isDarwin "-liconv"
   );
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of share/gitstatus/install
     romkatv_libgit2
     zlib
   ];
