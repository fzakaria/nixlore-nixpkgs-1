From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: only generate shell completions when possible
Date: Mon, 25 Nov 2024 12:39:40 +0000
Message-ID: <358982.patch.8901aab5ed63@nixpkgs.nixlore.dev>
In-Reply-To: <358982@nixpkgs.nixlore.dev>
References: <358982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358982/commits/8901aab5ed636c63d18e9791b8be39fff03a6836
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes cross builds
---
 pkgs/by-name/uv/uv/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index bbaa205a05a6..73ec3e84f860 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   cmake,
   fetchFromGitHub,
   installShellFiles,
@@ -40,7 +41,7 @@ rustPlatform.buildRustPackage rec {
   # Tests require python3
   doCheck = false;
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     export HOME=$TMPDIR
     installShellCompletion --cmd uv \
       --bash <($out/bin/uv --generate-shell-completion bash) \
