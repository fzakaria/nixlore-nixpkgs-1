From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symbolicator: fix build on Darwin
Date: Mon, 22 Jan 2024 06:15:38 +0000
Message-ID: <282801.patch.c315c0bb67c4@nixpkgs.nixlore.dev>
In-Reply-To: <282801@nixpkgs.nixlore.dev>
References: <282801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282801/commits/c315c0bb67c4915fff9f7dd0106f132e6437753f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the SystemConfiguration framework as a `buildInput`. Otherwise,
symbolicator fails to link on Darwin.

(cherry picked from commit 28efedc639868b539eb9f133049517476100a816)
---
 pkgs/by-name/sy/symbolicator/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/symbolicator/package.nix b/pkgs/by-name/sy/symbolicator/package.nix
index df1179da94dc..ebec2b81a6d8 100644
--- a/pkgs/by-name/sy/symbolicator/package.nix
+++ b/pkgs/by-name/sy/symbolicator/package.nix
@@ -40,6 +40,7 @@ rustPlatform.buildRustPackage rec {
     zstd
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
   env = {
