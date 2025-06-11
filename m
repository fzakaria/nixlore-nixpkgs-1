From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 11 Jun 2025 10:40:46 +0000
Message-ID: <412768.rc2139804665@nixpkgs.nixlore.dev>
In-Reply-To: <412768.patch.651abd930780@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev> <412768.patch.651abd930780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#discussion_r2139804665
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/versionCheckHook.section.md b/doc/hooks/versionCheckHook.section.md
> @@ -31,7 +31,7 @@ It does so in a clean environment (using `env --ignore-environment`), and it che
>  The variables that this phase control are:
>  
>  - `dontVersionCheck`: Disable adding this hook to the [`preInstallCheckHooks`](#ssec-installCheck-phase). Useful if you do want to load the bash functions of the hook, but run them differently.
> -- `versionCheckProgram`: The full path to the program that should print the `${version}` string. Defaults roughly to `${placeholder "out"}/bin/${pname}`. Using `$out` in the value of this variable won't work, as environment variables from this variable are not expanded by the hook. Hence using `placeholder` is unavoidable.
> +- `versionCheckProgram`: The full path to the program that should print the `${version}` string. Defaults to using the first non-null value `$binary` out of `${NIX_MAIN_PROGRAM}` and `${pname}`, in that order, to build roughly `${placeholder "out"}/bin/$binary`. Using `$out` in the value of this variable won't work, as environment variables from this variable are not expanded by the hook. Hence using `placeholder` is unavoidable.

Should these docs reference `${NIX_MAIN_PROGRAM}` or `meta.mainProgram`?
Where is the best place to document the value of $NIX_MAIN_PROGRAM?
