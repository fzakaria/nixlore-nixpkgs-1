From: "Cynthia Fox" <cyntheticfox@gh0st.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-qt: Add `meta.mainProgram`
Date: Tue, 12 Dec 2023 17:54:56 +0000
Message-ID: <273800.patch.cef02b1a2484@nixpkgs.nixlore.dev>
In-Reply-To: <273800@nixpkgs.nixlore.dev>
References: <273800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273800/commits/cef02b1a2484cfb0edd13dae5d71e5c31f4846af
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a `meta.mainProgram` attribute to allow use of `lib.getExe` properly
with this program.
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
