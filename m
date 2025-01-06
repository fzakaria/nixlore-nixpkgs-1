From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] thc-hydra: remove obsolete `TARGET_OS_*` workaround
Date: Mon, 06 Jan 2025 15:41:55 +0000
Message-ID: <371476.patch.13e8cecd5d99@nixpkgs.nixlore.dev>
In-Reply-To: <371476@nixpkgs.nixlore.dev>
References: <371476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371476/commits/13e8cecd5d99b1d48baa88c8a81f25a4c178fc26
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thc-hydra/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/th/thc-hydra/package.nix b/pkgs/by-name/th/thc-hydra/package.nix
index 57d059e0b75c..9ea9193057fd 100644
--- a/pkgs/by-name/th/thc-hydra/package.nix
+++ b/pkgs/by-name/th/thc-hydra/package.nix
@@ -43,8 +43,6 @@ stdenv.mkDerivation rec {
         --replace-fail "-lcurses" "-lncurses"
     '';
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-undef-prefix";
-
   nativeBuildInputs = lib.optionals withGUI [
     pkg-config
     makeWrapper
