From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inori: init at 0.2.2
Date: Tue, 07 Jan 2025 13:33:42 +0000
Message-ID: <371762.rc1905462115@nixpkgs.nixlore.dev>
In-Reply-To: <371762.rc1905417929@nixpkgs.nixlore.dev>
References: <371762@nixpkgs.nixlore.dev> <371762.rc1905417929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371762#discussion_r1905462115
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inori/package.nix b/pkgs/by-name/in/inori/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Client for the Music Player Daemon (MPD)";
> +    homepage = "https://github.com/eshrh/inori";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.all;

MPD [works on Windows](https://mpd.readthedocs.io/en/stable/user.html#compiling-for-windows) (although nixpkgs doesn't package it), and inori tries to be platform-independent by using crates like [dirs](https://docs.rs/dirs/latest/dirs/). As far as I know, inori should work on Windows (although this is untested).

https://github.com/NixOS/nixpkgs/blob/8f3e1f807051e32d8c95cd12b9b421623850a34d/pkgs/servers/mpd/default.nix#L286
