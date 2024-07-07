From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] voms: 2.1.0-rc2-unstable-2022-06-14 -> 2.1.0
Date: Sun, 07 Jul 2024 16:36:12 +0000
Message-ID: <325097.rc1667727145@nixpkgs.nixlore.dev>
In-Reply-To: <325097.rc1667689565@nixpkgs.nixlore.dev>
References: <325097@nixpkgs.nixlore.dev> <325097.rc1667689565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325097#discussion_r1667727145
X-GitHub-Login: ShamrockLee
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

> FYI rec may be faster on eval than a fixed point. Changing this for the sake of changing it I don't know if it is a good idea.

Glad to hear the cons of the fixed-point arguments. Thank you for this suggestion.
