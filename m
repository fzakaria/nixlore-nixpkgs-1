From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Wed, 26 Mar 2025 17:28:43 +0000
Message-ID: <392918.rc2014666798@nixpkgs.nixlore.dev>
In-Reply-To: <392918.patch.299a74fa8c18@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev> <392918.patch.299a74fa8c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#discussion_r2014666798
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/dtrace/0001-Patches-for-building-externally-to-Apple.patch b/pkgs/os-specific/darwin/apple-source-releases/dtrace/0001-Patches-for-building-externally-to-Apple.patch
> @@ -0,0 +1,260 @@
> [...]
> +
> + #if DTRACE_TARGET_APPLE_MAC
> +@@ -46,7 +46,7 @@
> +
> + #include "libproc.h"
> + #include "libproc_apple.h"
> +-#include "libproc_internal.h"
> ++// #include "libproc_internal.h"

It looks like this header is present in the `xnu` source release. You could take a look at the `apple-sdk.sourceRelease` stuff the other source release packages do to get internal headers, which might shrink the patch a bit and save some declaration‐guessing. It has `sys/codesign.h`, too, and `Libc` has `os/assumes.h`.
