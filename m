From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.27.8 -> 3.28.2
Date: Sat, 10 Feb 2024 15:40:22 +0000
Message-ID: <285472.rc1485173984@nixpkgs.nixlore.dev>
In-Reply-To: <285472.rc1485098473@nixpkgs.nixlore.dev>
References: <285472@nixpkgs.nixlore.dev> <285472.rc1485098473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285472#discussion_r1485173984
X-GitHub-Login: tfc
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

You're right, it was not intentional. Let me remove that line in the patch again.
