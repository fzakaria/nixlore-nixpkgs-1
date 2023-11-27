From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: init at 0.1.4
Date: Mon, 27 Nov 2023 00:16:13 +0000
Message-ID: <270121.rc1405516799@nixpkgs.nixlore.dev>
In-Reply-To: <270121.patch.d30dca1cd85f@nixpkgs.nixlore.dev>
References: <270121@nixpkgs.nixlore.dev> <270121.patch.d30dca1cd85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270121#discussion_r1405516799
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit name pname version src;
> +
> +  extraPkgs = pkgs:
> +    (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libthai ];
> +
> +  extraInstallCommands = ''
> +    # Installs .desktop files

```suggestion
    # remove version from entrypoint
    mv $out/bin/"$name" $out/bin/spacedrive

    # Install .desktop files
```
