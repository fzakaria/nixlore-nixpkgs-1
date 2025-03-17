From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Mon, 17 Mar 2025 05:30:53 +0000
Message-ID: <365057.rc1997957584@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927841995@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927841995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1997957584
X-GitHub-Login: RossComputerGuy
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

This is addressed with an assert that checks the attributes which `use*` changes matches the toolchain specific attributes.
