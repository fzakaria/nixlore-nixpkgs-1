From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] voms: 2.1.0-rc2-unstable-2022-06-14 -> 2.1.0
Date: Sun, 07 Jul 2024 13:02:31 +0000
Message-ID: <325097.rc1667689565@nixpkgs.nixlore.dev>
In-Reply-To: <325097.patch.e01566ac23ff@nixpkgs.nixlore.dev>
References: <325097@nixpkgs.nixlore.dev> <325097.patch.e01566ac23ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325097#discussion_r1667689565
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voms/package.nix b/pkgs/by-name/vo/voms/package.nix
> @@ -1,32 +1,33 @@
> [...]
> -, externalEtc ? "/etc"
> +  externalEtc ? "/etc",
>  }:
>  
> -stdenv.mkDerivation rec{
> -  pname = "voms-unstable";
> -  version = "2022-06-14";
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation rec {
```
FYI `rec` may be faster on eval than a [fixed point](https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2175087036). Changing this for the sake of changing it I don't know if it is a good idea.

I'm not suggesting to change this in the backport PR. But still, I'm only mentioning it here, because that's the PR I got pinged on my morning.

Nevermind.
