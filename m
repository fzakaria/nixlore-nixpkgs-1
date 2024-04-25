From: "sentientmonkey" <sentientmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x3270: 4.0ga9 -> 4.3ga8
Date: Thu, 25 Apr 2024 20:29:33 +0000
Message-ID: <304988.rc1580086976@nixpkgs.nixlore.dev>
In-Reply-To: <304988.rc1579321111@nixpkgs.nixlore.dev>
References: <304988@nixpkgs.nixlore.dev> <304988.rc1579321111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304988#discussion_r1580086976
X-GitHub-Login: sentientmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/x3270/default.nix b/pkgs/applications/terminal-emulators/x3270/default.nix
> @@ -1,39 +1,73 @@
> [...]
>  
> -  postConfigure = ''
> -    pushd c3270 ; ./configure ; popd
> +  postBuild = ''
> +    make install.man
>    '';
>  
> +  pathsToLink = [ "/share/man" ];

I added the extra `make install.man` above so that man pages are added for the builds, but I believe the pathsToLinks is needed to symlink them.
