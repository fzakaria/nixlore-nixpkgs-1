From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fast-build: init at 1.0.0
Date: Mon, 01 Jul 2024 22:02:21 +0000
Message-ID: <313554.rc1661582746@nixpkgs.nixlore.dev>
In-Reply-To: <313554.patch.71f2e6b8b030@nixpkgs.nixlore.dev>
References: <313554@nixpkgs.nixlore.dev> <313554.patch.71f2e6b8b030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313554#discussion_r1661582746
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${
> +      lib.makeBinPath [
> +        nix-eval-jobs
> +        nix-eval-jobs.nix
> +        nix-output-monitor
> +      ]

This is for riscv64 support:

```suggestion
      ]  ++ lib.optional (lib.meta.availableOn stdenv.buildPlatform nix-output-monitor.compiler) nix-output-monitor;
```
