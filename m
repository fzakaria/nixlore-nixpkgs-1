From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: fix typo (isLoongarch64 -> isLoongArch64)
Date: Fri, 10 Jan 2025 19:32:03 +0000
Message-ID: <372726.c2583761001@nixpkgs.nixlore.dev>
In-Reply-To: <372726@nixpkgs.nixlore.dev>
References: <372726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372726#issuecomment-2583761001
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this not go to master?

Nope
```
diff --cc pkgs/os-specific/linux/kernel/common-config.nix
index 302325018eac,43ed0d9aef95..000000000000
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@@ -499,7 -505,13 +499,17 @@@ le
          DRM_AMD_ACP = yes;

          # Enable AMD secure display when available
++<<<<<<< HEAD
 +        DRM_AMD_SECURE_DISPLAY = whenAtLeast "5.13" yes;
++=======
+         DRM_AMD_SECURE_DISPLAY = lib.mkIf (
+           with stdenv.hostPlatform;
+           (lib.versionAtLeast version "5.13" && (isx86 || isPower64))
+           || (lib.versionAtLeast version "6.2" && isAarch64 && !stdenv.cc.isClang)
+           || (lib.versionAtLeast version "6.5" && isLoongArch64 && !stdenv.cc.isClang)
+           || (lib.versionAtLeast version "6.10" && isRiscV64 && !stdenv.cc.isClang)
+         ) yes;
++>>>>>>> 08b8ea1361e4 (linux/common-config: fix typo (isLoongarch64 -> isLoongArch64))

          # Enable AMD image signal processor
          DRM_AMD_ISP = whenAtLeast "6.11" yes;
```
