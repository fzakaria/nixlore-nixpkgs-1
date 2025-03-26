From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.dtrace: init at 411
Date: Wed, 26 Mar 2025 18:23:43 +0000
Message-ID: <392918.rc2014780145@nixpkgs.nixlore.dev>
In-Reply-To: <392918.rc2014666798@nixpkgs.nixlore.dev>
References: <392918@nixpkgs.nixlore.dev> <392918.rc2014666798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392918#discussion_r2014780145
X-GitHub-Login: lf-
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

yeah i considered it; it turns out several of these imports are unnecessary and it was quite annoying to make that stuff work in a development environment (i had a directory i was copying xnu headers into before starting to ask the question of if i needed them at all).
