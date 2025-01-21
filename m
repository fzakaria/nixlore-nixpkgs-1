From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epsonscan2: 6.7.70.0 -> 6.7.70.0-01-2025, pin boost, minor refactor
Date: Tue, 21 Jan 2025 05:08:10 +0000
Message-ID: <375409.rc1923077654@nixpkgs.nixlore.dev>
In-Reply-To: <375409.patch.432c7e10d722@nixpkgs.nixlore.dev>
References: <375409@nixpkgs.nixlore.dev> <375409.patch.432c7e10d722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375409#discussion_r1923077654
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epsonscan2/package.nix b/pkgs/by-name/ep/epsonscan2/package.nix
> @@ -25,13 +25,17 @@
> [...]
> +  # Epson updates projects without changing their version numbers.
> +  # There can be multiple different packages identified by the same
> +  #version, so we also tag them with the month and year shown in
> +  # the Epson download page.
> +  version = "6.7.70.0-01-2025";
>  
> -  system = stdenv.hostPlatform.system;
> +  system = stdenv.buildPlatform.system;

Just as double check as I am still getting confused by the plattforms. We are selecting here which tarballs we want to use for the non free bundles.

Doesnt build platform specify where we are currently building and in the case we are crosscompiling then target the wrong architecture?

I guess at the end it should not make a lot difference as long as no one crosscompiles from aarch to x86, as it's x86 only anyways, but I assume that this is the reason why it was host platform before
