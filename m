From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scarlett2: init at 0-unstable-2024-04-06
Date: Wed, 13 Nov 2024 12:13:47 +0000
Message-ID: <329588.rc1840154154@nixpkgs.nixlore.dev>
In-Reply-To: <329588.patch.97f956f7ef1d@nixpkgs.nixlore.dev>
References: <329588@nixpkgs.nixlore.dev> <329588.patch.97f956f7ef1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329588#discussion_r1840154154
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scarlett2/package.nix b/pkgs/by-name/sc/scarlett2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  # the program expects to find firmware files in a directory called "firmware" relative to the resolved path of the binary
> +  postInstall = ''
> +    mkdir -p $out/share
> +    mv $out/bin/scarlett2 $out/share
> +    ln -s $out/share/scarlett2 $out/bin/scarlett2
> +    ln -s ${firmwareSrc}/firmware $out/share/firmware

Could also use `cp` to avoid dragging the whole source along.
