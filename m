From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 15:41:20 +0000
Message-ID: <347232.rc1792115997@nixpkgs.nixlore.dev>
In-Reply-To: <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.patch.9b12b9803339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792115997
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -38,56 +47,76 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    RUSTFLAGS = toString (
> +      map (arg: "-C link-arg=" + arg) [
> +        "-Wl,--push-state,--no-as-needed"
> +        "-lEGL"
> +        "-lwayland-client"
> +        "-Wl,--pop-state"
> +      ]
> +    );

These weren't necessary before in nixpkgs? Why are they necessary now? Was this broken before, or is there some other subtle change along with this diff? Was it covered by `runtimeDependencies`, and if so, why isn't that sufficient still? I know i basically didn't even flinch at similar statements in the upstream flake, but uh, i didn't actually understand the nuances of this difference. Why is it aesthetically worse here now?
