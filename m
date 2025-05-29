From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: strip weak C++ symbols in parallel
Date: Thu, 29 May 2025 17:26:05 +0000
Message-ID: <411299.rc2114422890@nixpkgs.nixlore.dev>
In-Reply-To: <411299.patch.f398f4689046@nixpkgs.nixlore.dev>
References: <411299@nixpkgs.nixlore.dev> <411299.patch.f398f4689046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411299#discussion_r2114422890
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -44,15 +44,16 @@ self: super: {
> [...]
> +        printf "Stripping weak C++ symbols from %s\n" "$stub"
>          llvm-readtapi --filetype=tbd-v5 "$stub" \
> -        | jq '
> +        | jq "
>            (.main_library, .libraries[]?).exported_symbols[]?.data.weak[]? |=
> -            select(startswith("__Z") | not)
> -        ' > $stub~
> +          select(startswith(\"__Z\") | not)

nit: indentation here is intentional (it is the RHS of the `|=` operator).
