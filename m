From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badlion-client: 3.15.0 -> 4.3.0
Date: Wed, 24 Jul 2024 07:25:52 +0000
Message-ID: <315505.rc1689278123@nixpkgs.nixlore.dev>
In-Reply-To: <315505.rc1688368486@nixpkgs.nixlore.dev>
References: <315505@nixpkgs.nixlore.dev> <315505.rc1688368486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315505#discussion_r1689278123
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
> @@ -25,7 +27,7 @@ in
>        description = "The Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
>        homepage = "https://client.badlion.net";
>        license = with licenses; [ unfree ];
> -      maintainers = with maintainers; [];
> -      platforms = platforms.linux;
> +      maintainers = with maintainers; [ ];
> +      platforms = [ "x86_64-linux" ];

How is that supposed to work when `src` is an ELF x86-64 executable file?
Sure, appimageTools doesn’t really care about that, but the resulting wrapper does not work for me.
```console
$ ./result/bin/badlion-client 
/nix/store/0bzw0cwp21gd8mhgp2r6qbg9yfg5asjl-badlion-client-4.3.0-extracted/AppRun: line 43: /nix/store/0bzw0cwp21gd8mhgp2r6qbg9yfg5asjl-badlion-client-4.3.0-extracted/BadlionClient: cannot execute binary file: Exec format error
/nix/store/0bzw0cwp21gd8mhgp2r6qbg9yfg5asjl-badlion-client-4.3.0-extracted/AppRun: line 43: /nix/store/0bzw0cwp21gd8mhgp2r6qbg9yfg5asjl-badlion-client-4.3.0-extracted/BadlionClient: Success
$ file /nix/store/0bzw0cwp21gd8mhgp2r6qbg9yfg5asjl-badlion-client-4.3.0-extracted/BadlionClient
/nix/store/0bzw0cwp21gd8mhgp2r6qbg9yfg5asjl-badlion-client-4.3.0-extracted/BadlionClient: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 3.2.0, BuildID[sha1]=de95722a2dd82ddae1c67bb86600eab2733a2b6e, not stripped
```
