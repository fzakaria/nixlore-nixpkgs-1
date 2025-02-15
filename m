From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] electron_32: fix log spam when building on x86_64-linux as well
Date: Sat, 15 Feb 2025 17:30:23 +0000
Message-ID: <382361.patch.3f514d36a7c3@nixpkgs.nixlore.dev>
In-Reply-To: <382361@nixpkgs.nixlore.dev>
References: <382361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382361/commits/3f514d36a7c353152c22e72a36f1edd2f4b7c960
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to ce04dc5edc28423ea4cb3a63b13aa40a912e1b8f.

Turns out the very same log spam is happening on x86_64-linux and not
just on aarch64-linux but hydra.nixos.org does not enforce the log limit
of 64mb for some reason.

I should have figured.
---
 pkgs/development/tools/electron/common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 06f50a74c5d0..ea2ec1579b31 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -161,13 +161,14 @@ in
 
   env =
     base.env
-    // lib.optionalAttrs (lib.versionOlder info.version "33" && stdenv.hostPlatform.isAarch64) {
+    // lib.optionalAttrs (lib.versionOlder info.version "33") {
       # Hydra fails to build electron_32.aarch64-linux as of 2025-01-05 due to
       # clang spamming deprecation warnings mid-build, causing the build log to
       # grow beyond the limit of 64mb and then getting killed by Hydra. This
       # renders our clang both too old for the latest chromium without the use
       # of -Wno-unknown-warning-option and also too new for electron_32 (M128).
-      # For some reason, this is exclusively happening on aarch64-linux. To
+      # For some reason, the log size limit appears to only be enforced on
+      # aarch64-linux. x86_64-linux happily succeeds to build with ~180mb. To
       # unbreak the build on h.n.o, we simply disable those warnings for now.
       # https://hydra.nixos.org/build/283952243
       NIX_CFLAGS_COMPILE = base.env.NIX_CFLAGS_COMPILE + " -Wno-deprecated";
