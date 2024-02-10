From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.27.8 -> 3.28.2
Date: Sat, 10 Feb 2024 12:53:29 +0000
Message-ID: <285472.rc1485098473@nixpkgs.nixlore.dev>
In-Reply-To: <285472.patch.1bee8a0b0ab9@nixpkgs.nixlore.dev>
References: <285472@nixpkgs.nixlore.dev> <285472.patch.1bee8a0b0ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285472#discussion_r1485098473
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/005-remove-systemconfiguration-dep.diff b/pkgs/by-name/cm/cmake/005-remove-systemconfiguration-dep.diff
> @@ -15,15 +15,15 @@ diff -Naur cmake-3.28.1/Utilities/cmcurl/CMakeLists.txt cmake-3.28.1-new/Utiliti
> [...]
> ++++ cmake-3.28.2-patched/Utilities/cmcurl/lib/curl_setup.h	2024-01-31 21:20:50
> +@@ -255,12 +255,7 @@
>    * performing this task will result in a synthesized IPv6 address.
>    */
>   #if defined(__APPLE__) && !defined(USE_ARES)
>  -#include <TargetConditionals.h>
> --#define USE_RESOLVE_ON_IPS 1
> + #define USE_RESOLVE_ON_IPS 1

Being closer to upstream again seems like an improvement, but since I didn't see any comment about this in the thread I wonder if this change was intentional?
