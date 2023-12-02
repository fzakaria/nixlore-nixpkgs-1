From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Sat, 02 Dec 2023 23:04:51 +0000
Message-ID: <269444.rc1412893035@nixpkgs.nixlore.dev>
In-Reply-To: <269444.rc1412591211@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.rc1412591211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1412893035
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

Less PRs is better given the limited number of committers IMO - 3 PRs becomes just 1 if you update accordingly. I'd prefer to combine the `mlt` update here and close out the bot PR.
