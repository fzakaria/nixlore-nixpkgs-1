From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] volk: 3.0.0 -> 3.1.2
Date: Sat, 27 Jul 2024 20:17:29 +0000
Message-ID: <330477.rc1694012828@nixpkgs.nixlore.dev>
In-Reply-To: <330477.rc1694011034@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev> <330477.rc1694011034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477#discussion_r1694012828
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volk/package.nix b/pkgs/by-name/vo/volk/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "volk";
> +  version = "3.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "gnuradio";
> +    repo = "volk";
> +    rev = "v${finalAttrs.version}";

> I'll take your word for it.
> 
> I can't see why this needs `finalAttrs` or to be a function rather than plain data (which I think are the options here)

Now I see that the docs don't motivate people to switch to `finalAttrs`, which is a shame... In general the keypoints to do that are:

1. Easier overriding
2. Not having to use `rec` which is discouraged and is evaluation expensive (see [this](https://nix.dev/guides/best-practices#recursive-attribute-set-rec)).
3. Nicer expressions if you need to reference `finalAttrs.finalPackage`.
