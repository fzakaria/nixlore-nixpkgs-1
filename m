From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.09.20 -> 23.11.29
Date: Wed, 29 Nov 2023 18:01:18 +0000
Message-ID: <269444.rc1409678783@nixpkgs.nixlore.dev>
In-Reply-To: <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
References: <269444@nixpkgs.nixlore.dev> <269444.patch.66f8bb337ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269444#discussion_r1409678783
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -1,79 +1,73 @@
> [...]
>    qtWrapperArgs = [
> -    "--prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1"
> -    "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"
> -    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ jack1 SDL2 ]}"
> +    "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
> +    "--set LADSPA_PATH ${ladspaPlugins}/lib/ladspa"
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [jack1 SDL2]}"
>      "--prefix PATH : ${mlt}/bin"

mlt in PATH is not needed anymore, because we substitute the full path above
