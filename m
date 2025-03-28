From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: reenable internationalisation
Date: Fri, 28 Mar 2025 15:11:44 +0000
Message-ID: <394024.patch.8e66359e1230@nixpkgs.nixlore.dev>
In-Reply-To: <394024@nixpkgs.nixlore.dev>
References: <394024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394024/commits/8e66359e1230932e65bb5947c64a60a97abc91e2
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per the release notes on breaking changes, we need this flag for neovim to support languages other than English
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index f600139c83e2..6c26e4d1a646 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -197,6 +197,7 @@ stdenv.mkDerivation (
         # That's because all dependencies were found and
         # third-party/CMakeLists.txt is not read at all.
         (lib.cmakeBool "USE_BUNDLED" false)
+        (lib.cmakeBool "ENABLE_TRANSLATIONS" true)
       ]
       ++ (
         if lua.pkgs.isLuaJIT then
