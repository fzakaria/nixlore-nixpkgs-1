From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ukmm: mark as broken on aarch64-linux
Date: Wed, 07 Aug 2024 23:07:57 +0000
Message-ID: <333109.patch.fadba0028d99@nixpkgs.nixlore.dev>
In-Reply-To: <333109@nixpkgs.nixlore.dev>
References: <333109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333109/commits/fadba0028d99642ed3e188e1d2bc468b9c0f1483
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/ukmm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/games/ukmm/default.nix b/pkgs/tools/games/ukmm/default.nix
index a13f65553e6e..a9d3ec9f190c 100644
--- a/pkgs/tools/games/ukmm/default.nix
+++ b/pkgs/tools/games/ukmm/default.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , rustPlatform
 , fetchFromGitHub
 , cmake
@@ -79,6 +80,7 @@ rustPlatform.buildRustPackage rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ kira-bruneau ];
     platforms = platforms.linux;
+    broken = stdenv.isLinux && stdenv.isAarch64;
     mainProgram = "ukmm";
   };
 }
