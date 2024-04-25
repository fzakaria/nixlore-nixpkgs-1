From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x3270: 4.0ga9 -> 4.3ga8
Date: Thu, 25 Apr 2024 11:35:40 +0000
Message-ID: <304988.rc1579321111@nixpkgs.nixlore.dev>
In-Reply-To: <304988.patch.80aac730a656@nixpkgs.nixlore.dev>
References: <304988@nixpkgs.nixlore.dev> <304988.patch.80aac730a656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304988#discussion_r1579321111
X-GitHub-Login: SuperSandro2000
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

That is unused, isn't it?
