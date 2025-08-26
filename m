From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdris2-rs: init at 1.0.2
Date: Tue, 26 Aug 2025 18:14:59 +0000
Message-ID: <425185.rc2301767829@nixpkgs.nixlore.dev>
In-Reply-To: <425185.rc2301725271@nixpkgs.nixlore.dev>
References: <425185@nixpkgs.nixlore.dev> <425185.rc2301725271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425185#discussion_r2301767829
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpdris2-rs/package.nix b/pkgs/by-name/mp/mpdris2-rs/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Exposing MPRIS V2.2 D-Bus interface for MPD";
> +    longDescription = ''
> +      A lightweight implementation of MPD to D-Bus bridge, which exposes MPD
> +      player and playlist information onto MPRIS2 interface so other programs
> +      can use this generic interface to retrieve MPD's playback state.
> +    '';
> +    homepage = "https://github.com/szclsya/mpdris2-rs";
> +    changelog = "https://github.com/szclsya/mpdris2-rs/blob/${finalAttrs.src.rev}/Changes.md";

I chose `rev` because it's populated anyway, whether directly by the commit hash (for `unstable`) or generated from tag (`refs/tags/${tag}`): https://github.com/NixOS/nixpkgs/blob/f846d3749e912488af37687cfb5ecf1f1ebc4b4b/pkgs/build-support/fetchgithub/default.nix#L110

This way any generated `meta.changelog` will be a valid URL.

There's one inconvenience tho: if a user attempts to override `src` with a FOD that doesn't have a `rev` attr, such as `fetchzip`/`fetchurl` or an Npins FOD (it uses `revision` instead of `rev`), `meta` will fail to evaluate. The workaround would be to use `v${finalAttrs.version}`, which will not fail on such overrides, but will generate wrong URLs.

Which one would you prefer?
