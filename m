From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 21 Aug 2024 11:22:14 +0000
Message-ID: <336221.rc1724884215@nixpkgs.nixlore.dev>
In-Reply-To: <336221.rc1724297012@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.rc1724297012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1724884215
X-GitHub-Login: eclairevoyant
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

`finalAttrs.pname` in a URL (and by extension, a fetcher) is objectively wrong. `pname` is our internal packaging attr, changing it should not break downloading sources.

However, `finalAttrs.version` is contentious, as it really should correspond to the upstream version (unless we're using an arbitrary commit, in which case you'd have to set `src.rev` manually anyway). No matter what is done (`let`, `rec`, or `finalAttrs`), you'll have to override `src`, particularly the hash, to get the right version; if you don't, you'll experience the well-known "FOD moment" in all 3 cases.

Basically I don't see a downside to leaving it as you wrote it, with `finalAttrs`.
