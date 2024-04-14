From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hiddify-next: init at 1.1.1
Date: Sun, 14 Apr 2024 07:45:21 +0000
Message-ID: <303085.rc1564538691@nixpkgs.nixlore.dev>
In-Reply-To: <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
References: <303085@nixpkgs.nixlore.dev> <303085.patch.32b565fabbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303085#discussion_r1564538691
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraPkgs = pkgs: with pkgs; [ libepoxy ];
> +  extraInstallCommands = ''
> +    runHook preInstall

Seems `runHook` is not needed.
