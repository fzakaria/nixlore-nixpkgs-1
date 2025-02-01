From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Sat, 01 Feb 2025 11:16:54 +0000
Message-ID: <359496.rc1938255726@nixpkgs.nixlore.dev>
In-Reply-To: <359496.patch.eab9d148d22e@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.patch.eab9d148d22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1938255726
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
> @@ -2,7 +2,10 @@
>    lib,
>    fetchFromGitHub,
>    stdenvNoCC,
> +  fontforge,
> +  python3Packages,
>  }:
> +

We want to have a python available with the modules, we need to run the included script.

```suggestion

let
  python3' = python3.withPackages (
    ps: with ps; [
      fonttools
      ttfautohint-py
    ]
  );
in
```
