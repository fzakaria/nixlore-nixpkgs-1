From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makedepf90: init at 1.0.0
Date: Thu, 27 Jun 2024 18:48:16 +0000
Message-ID: <320807.rc1657659275@nixpkgs.nixlore.dev>
In-Reply-To: <320807.patch.4298aa0f7b14@nixpkgs.nixlore.dev>
References: <320807@nixpkgs.nixlore.dev> <320807.patch.4298aa0f7b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320807#discussion_r1657659275
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makedepf90/package.nix b/pkgs/by-name/ma/makedepf90/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ gcc bison flex ];
> +
> +  nativeBuildInputs = [ autoconf ];
> +
> +  preBuild = ''
> +  '';
> +
> +  installPhase = ''

```nix
installPhase = ''
  runHook preInstall

  install -Dm755 -t $out/bin/ makedepf90

  runHook postInstall
'';
```
