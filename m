From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 09:49:45 +0000
Message-ID: <400430.rc2052203744@nixpkgs.nixlore.dev>
In-Reply-To: <400430.rc2052161166@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.rc2052161166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052203744
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +  dejagnu,
> +
> +  nix-update-script,
> +  nixosTests,
> +  callPackage,
> +}:
> +let
> +  build_src =

I previously didn't, but that resulted in all kinds of weird effects. Most importantly, i had to put the `prePatch` phase everywhere, which would also require defining the doc dependencies in perl everywhere. As it is now, only the `doCheck` bool has to care about cross, not the source.
