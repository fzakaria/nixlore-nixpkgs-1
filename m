From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan mod doesn't work in Prismlauncher on AMD due to not finding vulkan-loader
Date: Sat, 13 Apr 2024 10:31:30 +0000
Message-ID: <303765.c2053605650@nixpkgs.nixlore.dev>
In-Reply-To: <303765@nixpkgs.nixlore.dev>
References: <303765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303765#issuecomment-2053605650
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, to add additional libraries to the game's search path, you need to override `additionalLibs`.

```nix
prev.prismlauncher.override {
  additionalLibs = with final; [vulkan-loader];
}
```

After I did that, I was getting a SIGSEGV from `libwayland-client` though.

```
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007b7c82abd820, pid=213589, tid=213599
#
# JRE version: OpenJDK Runtime Environment (17.0.7+7) (build 17.0.7+7-nixos)
# Java VM: OpenJDK 64-Bit Server VM (17.0.7+7-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libwayland-client.so.0+0x8820]  wl_proxy_get_version+0x0
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/2skwm7ilmd4xd0sb9r5x6bmvl05vbhd2-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/scrumplex/.local/share/PrismLauncher/instances/vkmod/.minecraft/core.213589)
#
# An error report file with more information is saved as:
# /home/scrumplex/.local/share/PrismLauncher/instances/vkmod/.minecraft/hs_err_pid213589.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
```
