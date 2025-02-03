From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.5+11 -> 21.0.6+7
Date: Mon, 03 Feb 2025 13:50:30 +0000
Message-ID: <379073.c2631061659@nixpkgs.nixlore.dev>
In-Reply-To: <379073@nixpkgs.nixlore.dev>
References: <379073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379073#issuecomment-2631061659
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR exist to address the following issue when using the current version of jdk: 

```
java -version
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGILL (0x4) at pc=0x0000ffff83d3fc5c, pid=123095, tid=123096
#
# JRE version:  (21.0.5+1) (build )
# Java VM: OpenJDK 64-Bit Server VM (21.0.5+1-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-aarch64)
# Problematic frame:
# j  java.lang.System.registerNatives()V+0 java.base@21.0.5
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/kvqawn2a8n5c5jibjy3ca8bh1fqpq4rb-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/augusto/workspace/personal/nixpkgs/pkgs/development/compilers/openjdk/core.123095)
#
# An error report file with more information is saved as:
# /home/augusto/workspace/personal/nixpkgs/pkgs/development/compilers/openjdk/hs_err_pid123095.log
[0.041s][warning][os] Loading hsdis library failed
#
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
zsh: IOT instruction (core dumped)  java -version
```

Not sure it this is happening because of my system (Linux devbox 6.12.11 #1-NixOS SMP Thu Jan 23 16:23:05 UTC 2025 aarch64 GNU/Linux), but I found this similar issue on corretto corretto/corretto-21#85 witch points to https://bugs.openjdk.org/browse/JDK-8345296, that seems to be already merged
