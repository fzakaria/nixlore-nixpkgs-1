From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.3.10 -> 0.3.11
Date: Tue, 24 Sep 2024 14:05:25 +0000
Message-ID: <343033.rc1773426023@nixpkgs.nixlore.dev>
In-Reply-To: <343033.rc1769648348@nixpkgs.nixlore.dev>
References: <343033@nixpkgs.nixlore.dev> <343033.rc1769648348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343033#discussion_r1773426023
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -199,20 +200,24 @@ goBuild {
> [...]
> -    // lib.optionalAttrs stdenv.isLinux {
> -      inherit ollama-rocm ollama-cuda;
> -      service = nixosTests.ollama;
> -      service-cuda = nixosTests.ollama-cuda;
> -      service-rocm = nixosTests.ollama-rocm;
> -    };
> +
> +    updateScript = nix-update-script { };

https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript

This should allow the bot to in theory open new pull requests, or you can use it locally with

```
nix-shell maintainers/scripts/update.nix --argstr package ollama --argstr commit true
```
