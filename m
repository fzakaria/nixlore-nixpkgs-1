From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 16:18:33 +0000
Message-ID: <287796.rc1485187255@nixpkgs.nixlore.dev>
In-Reply-To: <287796.patch.265d45675767@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.patch.265d45675767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1485187255
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimikatz/package.nix b/pkgs/by-name/mi/mimikatz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-wmatI/rEMziBdNiA3HE3MJ0ckdpvsD+LdbB7SKOYdI0=";
> +    stripRoot=false;
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/mimikatz
> +    cp -a * $out/share/mimikatz

Also, could you install different binaries according to `stdenv.is64bit`?
