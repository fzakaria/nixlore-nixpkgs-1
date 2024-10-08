From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 16:41:36 +0000
Message-ID: <347232.rc1792200140@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792115997@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792115997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792200140
X-GitHub-Login: getchoo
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

>  Why are they necessary now?

They aren't

>  why isn't that sufficient still?

It worked fine, but it's really overkill for our purposes. `autoPatchelfHook` is for patching pre-built binaries; we don't need to do that when we are compiling. `runtimeDependencies` also links *all* libraries contained in the packages listed, rather than only what's needed (like here). It's sort of like a very big hammer for a very tiny nail
