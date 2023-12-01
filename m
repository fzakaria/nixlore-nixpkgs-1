From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Fri, 01 Dec 2023 22:54:01 +0000
Message-ID: <269444.rc1412640323@nixpkgs.nixlore.dev>
In-Reply-To: <269444.rc1412591211@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.rc1412591211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1412640323
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -1,78 +1,71 @@
> [...]
>  
> -  qtWrapperArgs = [
> -    "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
> -    "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"
> -    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ jack1 SDL2 ]}"
> -    "--prefix PATH : ${mlt}/bin"
> +  patches = [
> +    # remove when updating to shotcut 23.11

That PR could be combined here specifically bc it's a hard dependency (separate commit with `mlt` coming first ofc)
