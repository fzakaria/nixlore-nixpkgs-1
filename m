From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: fix paramiko dependency with patch
Date: Fri, 17 Nov 2023 14:27:31 +0000
Message-ID: <267972.rc1397399458@nixpkgs.nixlore.dev>
In-Reply-To: <267972.rc1396518647@nixpkgs.nixlore.dev>
References: <267972@nixpkgs.nixlore.dev> <267972.rc1396518647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267972#discussion_r1397399458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
> @@ -30,6 +31,15 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # https://github.com/Fizzadar/pyinfra/pull/1018
> +    (fetchpatch {
> +      name = "bump-paramiko-major-version.patch";
> +      url = "https://github.com/Fizzadar/pyinfra/commit/62a8f081279779c4f1eed246139f615cf5fed642.patch";
> +      hash = "sha256-aT9SeSqXOD76LFzf6R/MWTtavcW6fZT7chkVg9aXiBg=";
> +    })
> +  ];

It would work, and r-ryantm would then be more often able to make bump PRs, but I still prefer patches since they either cherry pick commits merged into the upstream, or at least link to an upstream discussion. If upstream later determines the dep relaxation breaks their app then i, who often watch such issues, can quickly make a PR to nixpkgs addressing this.
