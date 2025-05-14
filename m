From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] ccache: disable test.fileclone unconditionally
Date: Wed, 14 May 2025 10:23:56 +0000
Message-ID: <406990.patch.2542f2985b0c@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/2542f2985b0cf64412d80e5a3b08fcdd333ba1f7
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail consistently on zfs. This aligns with
the comment that the failure might depend on the filesystem.
---
 pkgs/by-name/cc/ccache/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index ac4cea89bc5b..00162a46eb58 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -95,10 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
   disabledTests =
     [
       "test.trim_dir" # flaky on hydra (possibly filesystem-specific?)
+      "test.fileclone" # flaky on hydra, also seems to fail on zfs
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       "test.basedir"
-      "test.fileclone" # flaky on hydra (possibly filesystem-specific?)
       "test.multi_arch"
       "test.nocpp2"
     ];
