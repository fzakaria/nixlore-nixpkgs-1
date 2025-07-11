From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: be clearer about what is being built
Date: Fri, 11 Jul 2025 08:13:14 +0000
Message-ID: <424160.rc2199995171@nixpkgs.nixlore.dev>
In-Reply-To: <424160.patch.261bba1fcdd3@nixpkgs.nixlore.dev>
References: <424160@nixpkgs.nixlore.dev> <424160.patch.261bba1fcdd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424160#discussion_r2199995171
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -28,16 +28,20 @@ jobs:
>            - runner: ubuntu-24.04
>              system: x86_64-linux
>              builds: [shell, manual-nixos, lib-tests]
> +            desc: shell, NixOS manual, lib/tests
>            - runner: ubuntu-24.04-arm
>              system: aarch64-linux
>              builds: [shell, manual-nixos, manual-nixpkgs, manual-nixpkgs-tests]
> +            desc: shell, NixOS and Nixpkgs manuals, Nixpkgs manual tests

I think we don't need to be 100% precise here, because we mostly want to say "look, this does **not** build packages".

So maybe just:

```suggestion
            desc: shell, docs
```
