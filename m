From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Sat, 09 Nov 2024 21:27:11 +0000
Message-ID: <354161.rc1835530007@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1835352444@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1835352444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1835530007
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  # sure the dep is in nativeBuildInputs.
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    # Run the installer script non-interactively
> +    echo -e '\ny' | PAGER=cat sh -e $src
> +
> +    mv TeamSpeak3-Client-linux_${arch}/* .

I think it would be helpful to justify why you think this is simpler - it's possible I'm missing something here.

My argument is that this approach is different to other unpackPhases (and in particular the stock stdenv one), which are usually "take $src file, uncompress it, and change the working directory into the decompressed content". In general, I would consider it simpler to be as similar as possible to other derivations.
