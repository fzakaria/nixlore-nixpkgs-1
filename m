From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Mon, 24 Jun 2024 10:52:22 +0000
Message-ID: <316431.rc1650817423@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1650817423
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +      --add-flags "-Xmx512M" \
> +      --set _JAVA_OPTIONS '-Dawt.useSystemAAFontSettings=lcd'
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/icons/hicolor/64x64/apps/

```suggestion
```
`install -D` creates all paths by default, so no need to create the directory manually
