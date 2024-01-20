From: "Wu Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x264: fix #224609
Date: Sat, 20 Jan 2024 16:26:31 +0000
Message-ID: <282371.patch.5f6c6a7f18ab@nixpkgs.nixlore.dev>
In-Reply-To: <282371@nixpkgs.nixlore.dev>
References: <282371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282371/commits/5f6c6a7f18ab86690d7e1ff42e5c3726f840821b
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refer https://github.com/archlinux/svntogit-packages/blob/packages/x264/trunk/PKGBUILD#L55
---
 pkgs/development/libraries/x264/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
index a011cf9c2000..027415c6afe7 100644
--- a/pkgs/development/libraries/x264/default.nix
+++ b/pkgs/development/libraries/x264/default.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
     ++ lib.optional (!stdenv.isi686) "--enable-pic"
     ++ lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "--cross-prefix=${stdenv.cc.targetPrefix}";
 
+  makeFlags = ["BASHCOMPLETIONSDIR=$(out)/share/bash-completion/completions" "install-bashcompletion" "install-lib-shared"];
+
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isx86 nasm;
 
   meta = with lib; {
