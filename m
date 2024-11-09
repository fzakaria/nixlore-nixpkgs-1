From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Sat, 09 Nov 2024 21:30:11 +0000
Message-ID: <354161.rc1835530343@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1835352444@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1835352444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1835530343
X-GitHub-Login: Atemu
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

I don't think it's worth discussing this at this point tbh. This is getting into bikeshedding territory.
