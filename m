From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 11:17:40 +0000
Message-ID: <354161.rc1832505381@nixpkgs.nixlore.dev>
In-Reply-To: <354161.patch.93a01b05975a@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.patch.93a01b05975a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832505381
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # Run the installer script non-interactively
> +    echo -e '\ny' | PAGER=cat sh -e $src
> +
> +    # Delete unecessary libraries - these are provided by nixos.
> +    pushd TeamSpeak3-Client-linux_amd64/

I'm not really a huge fan of this. Doing this in unpackPhase means it's somewhat expected to have gone into the subdirectory that this generates at the end anyway (and probably should be specified as sourceRoot, for instance), so the `mv * ..` isn't required.
