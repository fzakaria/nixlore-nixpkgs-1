From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlx: upgrade and fix build
Date: Sun, 22 Dec 2024 11:34:24 +0000
Message-ID: <367011.rc1894897524@nixpkgs.nixlore.dev>
In-Reply-To: <367011.rc1894673101@nixpkgs.nixlore.dev>
References: <367011@nixpkgs.nixlore.dev> <367011.rc1894673101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367011#discussion_r1894897524
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -26,6 +26,7 @@
>    cudaPackages,
>    # Enable the Sun Grid Engine bindings
>    enableSGE ? false,
> +  enablePRRTE ? true,

@Gabriella439 Ok, I correct myself: the switch turns off prrte and you are left with a pmix-only version of mpi. 
However, my point here is twofold: The introduction of the "enablePRRTE" feature is unrelated to the topic of this PR (i.e. the improvement of mlx). This is why I asked in the first place.
From your answer, I take it that there is no clear motivation for introducing that switch. If someone comes with a clear argument why a build without PRRTE would be a good idea, I am okay with putting it in.
IMHO we should not add code that has no clear purpose or motivation, as every line of code needs to be maintained in the future (and openmpi is already a big beast).
