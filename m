From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 18:11:05 +0000
Message-ID: <287796.rc1485210797@nixpkgs.nixlore.dev>
In-Reply-To: <287796.rc1485187255@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.rc1485187255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1485210797
X-GitHub-Login: D3vil0p3r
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

According to the usage on red teaming and pentesting activity, also `stdenv.is64bit` is not applicable here, because the pentester Linux could be 32-bit what the important aspect that the pentester knows is that the target Windows machine should be 64-bit.
