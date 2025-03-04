From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Tue, 04 Mar 2025 17:53:46 +0000
Message-ID: <387013.rc1979944366@nixpkgs.nixlore.dev>
In-Reply-To: <387013.patch.bf5a2b16aefc@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev> <387013.patch.bf5a2b16aefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#discussion_r1979944366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -75,8 +74,7 @@ buildGoModule rec {
> [...]
>        # Insert below the #!/bin/sh shebang
>        echo "$addToPath" | sed "/#!\/bin\/sh/r /dev/stdin" $src/scripts/assume >> $out/bin/assume
> -    ''
> -    + lib.optionalString withFish ''
> +
>        # Install fish script
>        install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
>        substituteInPlace $out/share/assume.fish \

Just replace the below line with --replace-fail /bin/fish fish
