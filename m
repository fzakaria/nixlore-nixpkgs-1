From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Thu, 23 Jan 2025 23:53:08 +0000
Message-ID: <365057.rc1927841995@nixpkgs.nixlore.dev>
In-Reply-To: <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.patch.10ca9eac5035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927841995
X-GitHub-Login: emilazy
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
> +      cc = if final.useLLVM || final.isDarwin then "clang"
> +        else if final.useArocc then "arocc"
> +        else if final.useZig then "zig"
> +        else "gcc";

As I suggested on Matrix, I think that we should assert that the input doesn’t contradict these computed values, so that they’re purely *output‐only* for now and `useLLVM` etc. are still the way to set them. That will ensure that we can get all the checks dealt with first, and only allow varying these freely once we’ve wired them up to the bootstrap, rather than letting people change these values in a way that doesn’t actually work.

(Of course not every combination of values will work at all, but setting them should at least make Nixpkgs *try* to respect them.)
