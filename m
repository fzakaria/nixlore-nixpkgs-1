From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chafa: support avif, jxl and svg image formats; add zsh completion; split outputs
Date: Fri, 21 Mar 2025 10:53:54 +0000
Message-ID: <369630.rc2007332070@nixpkgs.nixlore.dev>
In-Reply-To: <369630.patch.d4cfe92add42@nixpkgs.nixlore.dev>
References: <369630@nixpkgs.nixlore.dev> <369630.patch.d4cfe92add42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369630#discussion_r2007332070
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
> @@ -56,8 +67,9 @@ stdenv.mkDerivation rec {
>      "--with-xml-catalog=${docbook_xml_dtd_412}/xml/dtd/docbook/catalog.xml"
>    ];
>  
> -  # https://github.com/NixOS/nixpkgs/pull/240893#issuecomment-1635347507
> -  NIX_LDFLAGS = [ "-lwebp" ];
> +  postInstall = ''
> +    installShellCompletion --cmd chafa tools/completions/zsh-completion.zsh

Have you consider adding completions for other shells too?
See https://github.com/NixOS/nixpkgs/blob/d9af4cf1f4654b37ed5de83eda03c82515435b3a/pkgs/by-name/ya/yara-x/package.nix#L40-L45 for example.
