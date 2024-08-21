From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 03:59:44 +0000
Message-ID: <336221.rc1724344169@nixpkgs.nixlore.dev>
In-Reply-To: <336221.rc1724297012@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.rc1724297012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724344169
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

Hm, reading a bit more it seems the best practice is still up in the air?

e.g. https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1979152319 from @eclairevoyant:
> This isn't caused nor exacerbated by `finalAttrs` at all. If you override `version` and not `src`, even without `finalAttrs`, you'll also silently use the existing sources. That's just how FODs work.
> 
> The `finalAttrs` pattern in fact makes it easier to override `src`, as you _may_ only need to set `outputHash`

I'll un-revert back to using `finalAttrs` for now, pending further feedback and a consensus.
