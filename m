From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: fix cross-compilation
Date: Mon, 06 Jan 2025 15:46:26 +0000
Message-ID: <351032.rc1904315571@nixpkgs.nixlore.dev>
In-Reply-To: <351032.patch.e9126cb74bd9@nixpkgs.nixlore.dev>
References: <351032@nixpkgs.nixlore.dev> <351032.patch.e9126cb74bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351032#discussion_r1904315571
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
> @@ -9,16 +9,22 @@
>    libiconv,
>    mdbook,
>    nix-update-script,
> +  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
> +  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
> +  withDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,

```suggestion
  # run the compiled `just` to build the completions
  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
  # run the compiled `just` to build the man pages
  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
  # run the compiled `generate-book` utility to prepare the files for mdbook
  withDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
```

Just proposing some comments as initially someone (such as myself :sweat_smile: ) might think `mdbook` and `installManPage` are going to be executable on `buildPlatform` coming from `nativeBuildInputs` but it's more about using `just` or `generate-book`
