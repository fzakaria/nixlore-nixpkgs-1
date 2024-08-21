From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 03:12:13 +0000
Message-ID: <336221.rc1724305711@nixpkgs.nixlore.dev>
In-Reply-To: <336221.rc1724297012@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.rc1724297012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724305711
X-GitHub-Login: MattSturgeon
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

> Is this a common pattern?

I'm pretty new to packaging stuff, so really not the best person to ask. Just [searching the repo](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20finalAttrs.version&type=code) does bring up quite a few hits.

Maybe someone like @eclairevoyant would have an opinion?

> I think I might actually be surprised if overriding the version automatically changed `src`

I'm not sure. I can see where you're coming from, but is it common to override the `version` without actually downloading a different `src`? What would be the use-case?

Regardless, I'd like to take the time to get it right in this PR, so all feedback welcome!
