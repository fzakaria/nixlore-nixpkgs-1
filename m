From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.dyld: reinit at 1241.17
Date: Fri, 21 Feb 2025 13:19:13 +0000
Message-ID: <383137.rc1965463414@nixpkgs.nixlore.dev>
In-Reply-To: <383137.rc1964560717@nixpkgs.nixlore.dev>
References: <383137@nixpkgs.nixlore.dev> <383137.rc1964560717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383137#discussion_r1965463414
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0001-Disable-kdebug-trace.patch b/pkgs/os-specific/darwin/apple-source-releases/dyld/patches/0001-Disable-kdebug-trace.patch
> @@ -0,0 +1,108 @@
> [...]
> +index 1e6e3027d9..bac62cf72d 100644
> +--- a/dyld/Tracing.h
> ++++ b/dyld/Tracing.h
> +@@ -31,29 +31,25 @@
> + #include <mach-o/loader.h>
> + #include <TargetConditionals.h>
> + #include "Defines.h"
> +-#if TARGET_OS_EXCLAVEKIT

In that case, I’d like to leave it as-is. I think the current patch best captures the intent.
