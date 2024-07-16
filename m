From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Tue, 16 Jul 2024 11:34:17 +0000
Message-ID: <326372.rc1679234692@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1679234692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  checkFlags = [ "-skip=^TestChromiumBrowser_(screenshot|pdf)$" ];
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/gotenberg \
> +      --set PDFTK_BIN_PATH "${getExe pdftk}" \
> +      --set QPDF_BIN_PATH "${getExe qpdf}" \
> +      --set UNOCONVERTER_BIN_PATH "${unoconv'}/bin/unoconv" \

```suggestion
      --set UNOCONVERTER_BIN_PATH "${lib.getExe unoconv'}" \
```

just add meta.mainProgram in this PR
