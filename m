From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinfra: fix paramiko dependency with patch
Date: Fri, 17 Nov 2023 00:07:53 +0000
Message-ID: <267972.rc1396518647@nixpkgs.nixlore.dev>
In-Reply-To: <267972.patch.1ae41456dd32@nixpkgs.nixlore.dev>
References: <267972@nixpkgs.nixlore.dev> <267972.patch.1ae41456dd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267972#discussion_r1396518647
X-GitHub-Login: Janik-Haag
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

Do we really need a patch for that? shouldn't `pythonRelaxDepsHook` fix this in our case?
