From: "James Baker" <j.baker@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-workspaces: fix build on darwin
Date: Tue, 02 Jan 2024 17:02:26 +0000
Message-ID: <278308.patch.a0996202e69d@nixpkgs.nixlore.dev>
In-Reply-To: <278308@nixpkgs.nixlore.dev>
References: <278308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278308/commits/a0996202e69d63f1799a50b0b3b43af311dd36e7
X-GitHub-Login: j-baker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo-workspaces needs SystemConfiguration on recent versions of Darwin.
---
 pkgs/development/tools/rust/cargo-workspaces/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/rust/cargo-workspaces/default.nix b/pkgs/development/tools/rust/cargo-workspaces/default.nix
index a4e796381cd9..3f97405fb678 100644
--- a/pkgs/development/tools/rust/cargo-workspaces/default.nix
+++ b/pkgs/development/tools/rust/cargo-workspaces/default.nix
@@ -32,6 +32,7 @@ rustPlatform.buildRustPackage rec {
     zlib
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
   env = {
