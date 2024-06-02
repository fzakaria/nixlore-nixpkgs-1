From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Sun, 02 Jun 2024 21:46:31 +0000
Message-ID: <303085.rc1623657882@nixpkgs.nixlore.dev>
In-Reply-To: <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev> <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#discussion_r1623657882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraPkgs = pkgs: with pkgs; [ libepoxy ];
> +  extraInstallCommands = ''
> +    mv $out/bin/${pname} $out/bin/hiddify

```suggestion
    mv $out/bin/hiddify-next $out/bin/hiddify
```
