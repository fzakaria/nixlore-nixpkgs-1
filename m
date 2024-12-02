From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lazygit: use go1.22
Date: Mon, 02 Dec 2024 15:42:33 +0000
Message-ID: <361125.patch.868ae9a62f97@nixpkgs.nixlore.dev>
In-Reply-To: <361125@nixpkgs.nixlore.dev>
References: <361125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361125/commits/868ae9a62f97dcb18d967e4816422f2e68306da9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression in go1.23 see
https://github.com/jesseduffield/lazygit/issues/4002

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/la/lazygit/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index d1fcbdcc7b0e..54ac4b57d9ea 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  buildGoModule,
+  buildGo122Module,
   fetchFromGitHub,
   lazygit,
   testers,
 }:
-buildGoModule rec {
+# Regression in go1.23 see https://github.com/jesseduffield/lazygit/issues/4002
+buildGo122Module rec {
   pname = "lazygit";
   version = "0.44.1";
 
