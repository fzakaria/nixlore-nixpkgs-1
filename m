From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfs_undelete: new at 2023-04-12
Date: Thu, 18 Jan 2024 22:48:58 +0000
Message-ID: <281881.rc1458056862@nixpkgs.nixlore.dev>
In-Reply-To: <281881.r1830674249@nixpkgs.nixlore.dev>
References: <281881@nixpkgs.nixlore.dev> <281881.r1830674249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281881#discussion_r1458056862
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfs_undelete/default.nix b/pkgs/tools/filesystems/xfs_undelete/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ tcl-8_6 tcllib coreutils ];
> +  nativeBuildInputs = [ makeWrapper tcl-8_6.tclPackageHook ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp xfs_undelete $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 xfs_undelete -t $out/bin
    runHook postInstall
  '';
```
