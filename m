From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Tue, 17 Dec 2024 00:14:03 +0000
Message-ID: <364133.rc1887732668@nixpkgs.nixlore.dev>
In-Reply-To: <364133.patch.d03158154119@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.patch.d03158154119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r1887732668
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchurl {
> +    url = "https://downloads.zohocdn.com/zmail-desktop/linux/${pname}-lite-x64-v${version}.AppImage";
> +    hash = "sha256-TiPf5tQnVjPpzteSxIa4RLEyYBx6ohnnxPTAG0JjnrM=";
> +  };
> +
> +  appimageContents = appimageTools.extractType1 { inherit pname version src; };
> +in
> +appimageTools.wrapType1 {

Likewise, wrapType1 is an alias of wrapType2
```suggestion
appimageTools.wrapType2 {
```
