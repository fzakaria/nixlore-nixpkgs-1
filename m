From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sile:_0.15.6_=E2=86=92_0.15.7?=
Date: Wed, 27 Nov 2024 21:41:27 +0000
Message-ID: <359303.rc1861272428@nixpkgs.nixlore.dev>
In-Reply-To: <359303.patch.9be80e3867ea@nixpkgs.nixlore.dev>
References: <359303@nixpkgs.nixlore.dev> <359303.patch.9be80e3867ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359303#discussion_r1861272428
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
> @@ -115,6 +115,9 @@ stdenv.mkDerivation (finalAttrs: {
>        ps:
>        with ps;
>        [
> +        # used for module detection, also recommended at runtime for 3rd party module installation
> +        luarocks

Hmm I'm not sure about this... The idea is to enable the user to add additional lua modules? If yes, they I'd recommend a completely new approach, that fits the Nix culture:

Create 2 packages: `sile` and `sile.passthru.unwrapped`. The later won't be functional outside a `LUA_{,C}PATH` environment that includes at least the packages listed below. The former will wrap the `sile` binary of the later, such that the top-level attribute will be functional out of the box ("batteries included"), and the later will be used by advanced users who know how to define their environment such that it will include the lua dependencies etc. (see https://direnv.net/ for example).

What do you think of the idea?
