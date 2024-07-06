From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Sat, 06 Jul 2024 07:04:14 +0000
Message-ID: <319535.rc1667319385@nixpkgs.nixlore.dev>
In-Reply-To: <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.patch.b896cba908d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1667319385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/wrapper.nix b/pkgs/by-name/na/nautilus/wrapper.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  paths = [ nautilus ] ++ nautilusExtensions;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram "$out/bin/nautilus" \
> +      --set "NAUTILUS_4_EXTENSION_DIR" "$out/lib/nautilus/extensions-4"

We might want to also wrap `XDG_DATA_DIRS` so that the wrapper can install `nautilus-python` scripts. Not sure if we should re-use the `nautilusExtensions` argument or create a new one, though.
