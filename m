From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: fix cross build
Date: Fri, 27 Jun 2025 02:00:37 +0000
Message-ID: <414036.rc2170543705@nixpkgs.nixlore.dev>
In-Reply-To: <414036.patch.fd6bfb9f14eb@nixpkgs.nixlore.dev>
References: <414036@nixpkgs.nixlore.dev> <414036.patch.fd6bfb9f14eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414036#discussion_r2170543705
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -47,6 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  # Needed for cross compilation to avoid check errors
> +  # https://github.com/NixOS/nixpkgs/issues/413910
> +  configureFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +    "kyua_cv_getopt_plus=yes"
> +    "kyua_cv_attribute_noreturn=yes"
> +    "kyua_cv_getcwd_works=yes"

to get this using the host `bash`, add to configureFlags:
```
  "ATF_SHELL=${lib.getExe bashNonInteractive}"
```

I'm not sure the solution on darwin: if they have `/bin/sh`, you could just use that instead of `bashNonInteractive`?
