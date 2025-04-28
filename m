From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configarr: init at 1.13.4
Date: Mon, 28 Apr 2025 07:52:20 +0000
Message-ID: <402381.rc2063086446@nixpkgs.nixlore.dev>
In-Reply-To: <402381.patch.e0092cfbb713@nixpkgs.nixlore.dev>
References: <402381@nixpkgs.nixlore.dev> <402381.patch.e0092cfbb713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402381#discussion_r2063086446
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/configarr/package.nix b/pkgs/by-name/co/configarr/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +
> +    install -D -t $out/share bundle.cjs

The `-D` option of install implicitly includes creating the target directory (like `mkdir $out`)
