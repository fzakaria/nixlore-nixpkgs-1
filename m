From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: make platform extraConfig injection opt-out
Date: Sun, 01 Jun 2025 22:23:04 +0000
Message-ID: <413059.patch.b27f4c3d97d6@nixpkgs.nixlore.dev>
In-Reply-To: <413059@nixpkgs.nixlore.dev>
References: <413059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413059/commits/b27f4c3d97d6f6e57c420e8ed56654a0dccaf82b
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs/os-specific/linux/kernel/generic.nix unconditionally adds default
config options from lib/systems/platforms.nix, in particular those found
in `stdenv.hostPlatform.linux-kernel.extraConfig`, to the generic kernel
builder's `extraConfig` argument.

There is no way to not have these defaults applied, except for an
overlay which patches the stdenv.

In my case this would inject non-existing config options on an armv7
platform, forcing the `ignoreConfigErrors` argument of the generic
kernel build to be set to `true` (otherwise the `kernel.configfile`
build fails due to unused config options). Coincidentally this argument
is also set to `true` on all platforms but x86 and aarch64.

To address the issue, a new argument is introduced to the generic kernel
builder derivation, which allows to opt out of the addition of the
aforementioned platform specific configuration options to be injected.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/os-specific/linux/kernel/generic.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 6c8ae502731e..f5aa01fd24f9 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -34,6 +34,9 @@ let
       # Legacy overrides to the intermediate kernel config, as string
       extraConfig ? "",
 
+      # Use the platform specific extraConfig from ../../../../lib/systems/platforms.nix
+      usePlatformExtraConfig ? true,
+
       # Additional make flags passed to kbuild
       extraMakeFlags ? [ ],
 
@@ -134,7 +137,9 @@ let
         configfile.moduleStructuredConfig.intermediateNixConfig
         # extra config in legacy string format
         + extraConfig
-        + stdenv.hostPlatform.linux-kernel.extraConfig or "";
+        + lib.strings.optionalString usePlatformExtraConfig (
+          stdenv.hostPlatform.linux-kernel.extraConfig or ""
+        );
 
       structuredConfigFromPatches = map (
         {
