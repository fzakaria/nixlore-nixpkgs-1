From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: disable V8 Maglev on riscv64
Date: Sat, 12 Dec 2026 15:19:20 +0000
Message-ID: <601401.patch.5c2dac717698@nixpkgs.nixlore.dev>
In-Reply-To: <601401@nixpkgs.nixlore.dev>
References: <601401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601401/commits/5c2dac7176983bd9cf74e040569ba40c0cbc1cd7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

V8's Maglev riscv64 backend references
MacroAssembler::FloatMinMaxHelper<double>, which has no definition, so
linking mksnapshot fails:

  undefined reference to
  `v8::internal::MacroAssembler::FloatMinMaxHelper<double>(...)'

Node.js' own riscv64 release builds fail the same way, so this is an
upstream bug. Node 24 has no Maglev configuration at all and builds
fine, which pins the regression to V8 14.6 in node 26.

Drop Maglev on riscv64 until it is fixed upstream.

Assisted-by: OpenCode (MiniMax M4)
(cherry picked from commit 13372d70588a3e889ed9231890bb8aaea02d5499)
---
 pkgs/development/web/nodejs/nodejs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 9afcf49766ed..3f61ac971d3e 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -326,6 +326,11 @@ let
         "--emulator=${emulator}"
       ]
       ++ lib.optional useSharedTemporal "--v8-enable-temporal-support"
+      ++ lib.optionals (stdenv.hostPlatform.isRiscV64 && lib.versionAtLeast version "26") [
+        # V8's Maglev riscv64 backend references an undefined
+        # MacroAssembler::FloatMinMaxHelper<double>, breaking mksnapshot linking.
+        "--v8-disable-maglev"
+      ]
       ++ lib.optionals (lib.versionOlder version "19") [ "--without-dtrace" ]
       ++ lib.optionals (lib.versionAtLeast version "22") [ "--use-prefix-to-find-headers" ]
       ++ map (name: "--shared-${name}") (builtins.attrNames allSharedLibDeps);
