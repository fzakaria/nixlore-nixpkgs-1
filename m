From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Tue, 02 Jul 2024 16:42:47 +0000
Message-ID: <288895.rc1662856306@nixpkgs.nixlore.dev>
In-Reply-To: <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1662856306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  unpackPhase = ''
> +    mkdir -p $out/{bin,share/rainbowcrack}
> +    unzip $src -d $out || true
> +  '';
> +
> +  installPhase = ''
> +    cp -r $out/rainbowcrack-1.8-linux64/*.txt $out/share/rainbowcrack

Use `install` command from current dir to `$out` instead.
