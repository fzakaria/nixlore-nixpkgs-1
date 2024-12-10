From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genemichaels: 0.1.21 -> 0.5.7
Date: Tue, 10 Dec 2024 02:45:25 +0000
Message-ID: <363473.rc1877166944@nixpkgs.nixlore.dev>
In-Reply-To: <363473.rc1876902375@nixpkgs.nixlore.dev>
References: <363473@nixpkgs.nixlore.dev> <363473.rc1876902375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363473#discussion_r1877166944
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
> @@ -1,23 +1,29 @@
> [...]
> +    repo = "genemichaels";
> +    rev = "genemichaels-v${version}";
> +    hash = "sha256-qPyIC9AbRQI+inBft7Dd5R5v+tXtJcZdiV4lBIBwpyM=";
>    };
> +
> +  cargoHash = "sha256-yPxgYf8N3Dqns/uKhdM++jpzG7zTPhCVVq+7WA9G/SM=";
> +
> +  cargoBuildFlags = [ "--package ${pname}" ];

Hey getchoo

I have a concern with only testing the `genemichaels` package. After version 0.5.7, the author moved the [aargvark](https://github.com/andrewbaxter/aargvark) crate which was being developed separately into the `genemichaels` repository. You can see that happening on this commit: https://github.com/andrewbaxter/genemichaels/commit/957658df78fd1920a385bda9a2919cbeec6f10c5. Their reasoning being that, "They're colocated because of interwtined dependencies and having a single repo makes releasing easier.". After they merged the two repositories, their commits have failed to pass CI because of a failing test in `aargvark`. I was originally going to include the `cargoTestFlags` attribute but if you only target the `genemichaels` package, it will succeed. Because of it's dependence on `aargvark`, I left the `cargoTestFlags` attribute out so that all crates would be built and tested. What do you think the best action is?
