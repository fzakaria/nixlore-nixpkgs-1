From: "jee-mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] remove macos support
Date: Wed, 02 Oct 2024 02:43:44 +0000
Message-ID: <345820.patch.75eacbbc95de@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820/commits/75eacbbc95de8557dbfd5df33b8279a971c38a0c
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canarytail/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ca/canarytail/package.nix b/pkgs/by-name/ca/canarytail/package.nix
index 2f3f87f10ee7..4d77d4b4e531 100644
--- a/pkgs/by-name/ca/canarytail/package.nix
+++ b/pkgs/by-name/ca/canarytail/package.nix
@@ -3,7 +3,6 @@
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
-, IOKit
 }:
 
 buildGoModule rec {
@@ -25,13 +24,8 @@ buildGoModule rec {
 
   ldflags = [ "-s" "-w" "-X main.Version=v${version}" ];
 
-  # prevent `error: 'TARGET_OS_MAC' is not defined`
-  env.CGO_CFLAGS = "-Wno-undef-prefix";
-
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
-
   preCheck = ''
     export HOME=$(mktemp -d)
     mkdir -p $out/bin
