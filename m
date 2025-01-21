From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 13:45:54 +0000
Message-ID: <365057.rc1923757875@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1923757875
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -92,6 +96,21 @@ let
> [...]
>        useLLVM = final.isFreeBSD || final.isOpenBSD;
> +      useArocc = false;
> +      useZig = false;
> +
> +      cc = if final.useLLVM then "clang"
> +        else if final.useArocc then "arocc"
> +        else if final.useZig then "zig"
> +        else "gcc";

Won’t this evaluate to `gcc` on Darwin?
