From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] darwin.stdenv: fix scons Python override
Date: Sun, 21 Jul 2024 01:35:54 +0000
Message-ID: <328799.patch.312e20a31215@nixpkgs.nixlore.dev>
In-Reply-To: <328799@nixpkgs.nixlore.dev>
References: <328799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328799/commits/312e20a3121573cb0ed99f0ffe518810d853d74b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces the number of Python builds in the bootstrap to two: a minimal build and a normal build. Both have LTO disabled, which is required due to missing LLVM LTO libraries. This is necessary to correctly enable LTO builds in Python because it needs `llvm-ar` from `stdenv.cc.cc.libllvm`, which does not exist in the bootstrap.
---
 pkgs/stdenv/darwin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index bc9ccd1b67aa..4a2055c25e00 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -547,6 +547,8 @@ in
         buildInputs = old.buildInputs or [ ] ++ [ self.darwin.CF ];
       });
 
+      scons = super.scons.override { python3Packages = self.python3Minimal.pkgs; };
+
       darwin = super.darwin.overrideScope (selfDarwin: superDarwin: {
         apple_sdk = superDarwin.apple_sdk // {
           inherit (prevStage.darwin.apple_sdk) sdkRoot;
