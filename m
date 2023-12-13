From: "Cynthia Fox" <cyntheticfox@gh0st.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: Add `meta.mainProgram`
Date: Wed, 13 Dec 2023 15:19:21 +0000
Message-ID: <273997.patch.c5daa0ff33e7@nixpkgs.nixlore.dev>
In-Reply-To: <273997@nixpkgs.nixlore.dev>
References: <273997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273997/commits/c5daa0ff33e75abc998a140a4bf4ff4c33415484
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `meta.mainProgram` attribute to allow use of `lib.getExe` properly
with this program.

(cherry picked from commit cef02b1a2484cfb0edd13dae5d71e5c31f4846af)
---
 pkgs/applications/editors/neovim/neovim-qt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
index a8483f0db348..75067585653b 100644
--- a/pkgs/applications/editors/neovim/neovim-qt.nix
+++ b/pkgs/applications/editors/neovim/neovim-qt.nix
@@ -37,6 +37,7 @@ mkDerivation rec {
     description = "Neovim client library and GUI, in Qt5";
     homepage = "https://github.com/equalsraf/neovim-qt";
     license     = licenses.isc;
+    mainProgram = "nvim-qt";
     maintainers = with maintainers; [ peterhoeg ];
     inherit (neovim.meta) platforms;
   };
