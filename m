From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] ccache: disable test.fileclone unconditionally
Date: Sun, 11 May 2025 00:00:13 +0000
Message-ID: <406011.patch.e8e3913fa856@nixpkgs.nixlore.dev>
In-Reply-To: <406011@nixpkgs.nixlore.dev>
References: <406011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406011/commits/e8e3913fa856132c370b5f8eb5d6c3a1bec86b26
X-GitHub-Login: xokdvium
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
