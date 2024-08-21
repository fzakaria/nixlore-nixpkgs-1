From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 03:02:10 +0000
Message-ID: <336221.rc1724297012@nixpkgs.nixlore.dev>
In-Reply-To: <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724297012
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -10,18 +10,17 @@
> [...]
>    inherit pname;
>    version = "0.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "Nexus-Mods";
>      repo = "NexusMods.App";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

This is interesting.  Is this a common pattern?

I think I might actually be surprised if overriding the version automatically changed `src`, but it does seem like it could be useful anywhere `rec` is currently used...
