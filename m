From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rainbowcrack: init at 1.8
Date: Tue, 02 Jul 2024 16:43:06 +0000
Message-ID: <288895.rc1662856754@nixpkgs.nixlore.dev>
In-Reply-To: <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
References: <288895@nixpkgs.nixlore.dev> <288895.patch.b1f384c6f7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288895#discussion_r1662856754
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installPhase = ''
> +    cp -r $out/rainbowcrack-1.8-linux64/*.txt $out/share/rainbowcrack
> +    cp -r $out/rainbowcrack-1.8-linux64/rt* $out/rainbowcrack-1.8-linux64/rcrack $out/bin
> +    chmod +x $out/bin/*
> +    rm -rf $out/rainbowcrack-1.8-linux64
> +  '';
> +
> +  runtimeDependencies = [ alglib ];

This does not take effect without `autoPatchelfHook`.
