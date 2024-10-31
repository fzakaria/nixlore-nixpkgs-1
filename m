From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lsd: switch to apple-sdk_11
Date: Thu, 31 Oct 2024 07:50:00 +0000
Message-ID: <352554.patch.5443f77e2b04@nixpkgs.nixlore.dev>
In-Reply-To: <352554@nixpkgs.nixlore.dev>
References: <352554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352554/commits/5443f77e2b042e9b20b4ca1243d237f83d013aae
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
index 9be5a2ef0dd6..98c2e8dfc8b1 100644
--- a/pkgs/by-name/ls/lsd/package.nix
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
-  darwin,
+  apple-sdk_11,
   pandoc,
   testers,
   lsd,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
     pandoc
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
 
   postInstall = ''
     pandoc --standalone --to man doc/lsd.md -o lsd.1
