From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taterclient-ddnet: 9.0.0 -> 9.0.1
Date: Sat, 30 Nov 2024 20:41:55 +0000
Message-ID: <360538.rc1864495460@nixpkgs.nixlore.dev>
In-Reply-To: <360538.rc1864480240@nixpkgs.nixlore.dev>
References: <360538@nixpkgs.nixlore.dev> <360538.rc1864480240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360538#discussion_r1864495460
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taterclient-ddnet/package.nix b/pkgs/by-name/ta/taterclient-ddnet/package.nix
> @@ -34,18 +34,18 @@ let
> [...]
> +  version = "9.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "sjrc6";
>      repo = "taterclient-ddnet";
> -    rev = finalAttrs.version;
> -    hash = "sha256-2vWZ5RE65nJrKEtqD2/vK0RKnIK3mSYdlcS/OD9jFvw=";
> +    rev = "refs/tags/V${finalAttrs.version}";

> i can see that we're being more specific with defining `refs/tags` - but is there an explicit reason to use it?
> 
> we're targetting the specific rev properly with `finalAttrs.version` already, aren't we?
> 
> i'm not against it, just curious.

Using `refs/tags` allows you to explicitly use Git tags, otherwise it might target a branch with that name.
