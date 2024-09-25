From: "Congee" <congeec@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ra-multiplex: fix typo on wrapProgram --suffix PATH
Date: Wed, 25 Sep 2024 15:48:34 +0000
Message-ID: <344462.patch.db9b9f9a49ca@nixpkgs.nixlore.dev>
In-Reply-To: <344462@nixpkgs.nixlore.dev>
References: <344462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344462/commits/db9b9f9a49ca787caad81db239d2663a953b8248
X-GitHub-Login: Congee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/ra-multiplex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/ra-multiplex/default.nix b/pkgs/development/tools/rust/ra-multiplex/default.nix
index 77e7e33e9f5d..6efa73f23d7b 100644
--- a/pkgs/development/tools/rust/ra-multiplex/default.nix
+++ b/pkgs/development/tools/rust/ra-multiplex/default.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
 
   postInstall = ''
     wrapProgram $out/bin/ra-multiplex \
-      --suffix PATH ${lib.makeBinPath [ rust-analyzer ]}
+      --suffix PATH : ${lib.makeBinPath [ rust-analyzer ]}
   '';
 
   meta = with lib; {
