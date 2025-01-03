From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.72.2 -> 0.73.0
Date: Fri, 03 Jan 2025 17:47:27 +0000
Message-ID: <369408.rc1902022608@nixpkgs.nixlore.dev>
In-Reply-To: <369408.rc1901797903@nixpkgs.nixlore.dev>
References: <369408@nixpkgs.nixlore.dev> <369408.rc1901797903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369408#discussion_r1902022608
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
> @@ -48,7 +48,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    dontConfigure = true;
>    dontBuild = true;
>  
> +  # 0.73.0 started shipping bindings for dragonflybsd-x86-64 which is ELFOSABI_SYSV
> +  autoPatchelfIgnoreMissingDeps = [
> +    "libc.so.8" # from jna plugin dragonflybsd-x86-64/libjnidispatch.so

i removed now manually all jna plugins, that match not our system. I thought initially that i should do some fancy find magic, tho as we just have one supported architecture in `meta.platforms`, i leave that for the situation we add more there.
