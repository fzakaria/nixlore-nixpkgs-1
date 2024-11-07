From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] teamspeak3: modernise
Date: Thu, 07 Nov 2024 13:36:09 +0000
Message-ID: <354161.rc1832693650@nixpkgs.nixlore.dev>
In-Reply-To: <354161.rc1832505381@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev> <354161.rc1832505381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161#discussion_r1832693650
X-GitHub-Login: Scrumplex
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

> It seems more sensible to me to have the installer be ran in the `buildPhase` rather than the `unpackPhase` as that's the primary process that produces the desired binaries.

I'd argue that we are not producing binaries, but merely extracting them. The same way we let `dpkg` extract .deb files in unpackPhase, I'd argree with @lukegb, that we should extract these files durin unpackPhase. That would also allow people to add `patches` and other tasks to the patch phases.
