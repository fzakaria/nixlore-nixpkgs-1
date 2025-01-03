From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio: 0.72.2 -> 0.73.0
Date: Fri, 03 Jan 2025 14:41:14 +0000
Message-ID: <369408.rc1901848097@nixpkgs.nixlore.dev>
In-Reply-To: <369408.rc1901797903@nixpkgs.nixlore.dev>
References: <369408@nixpkgs.nixlore.dev> <369408.rc1901797903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369408#discussion_r1901848097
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

atm we ship all jna files, the dragonflybsd is just new and we break on autopatch try.
Tho i can try to remove them according everything that is not `stdenv.hostPlatform.system`.

i was actually thinking about that prior ignoring autopatch, tho as i did not find other occurences where we remove jna plugins, i but other places where we autopatch ignore, i opted for doing what others do
