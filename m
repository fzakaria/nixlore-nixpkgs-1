From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chafa: support avif, jxl and svg image formats; add zsh completion; split outputs
Date: Sat, 22 Mar 2025 05:48:48 +0000
Message-ID: <369630.rc2008674209@nixpkgs.nixlore.dev>
In-Reply-To: <369630.rc2007332070@nixpkgs.nixlore.dev>
References: <369630@nixpkgs.nixlore.dev> <369630.rc2007332070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369630#discussion_r2008674209
X-GitHub-Login: folliehiyuki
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

The project only provides a shell completion file for zsh (https://github.com/hpjansson/chafa/tree/master/tools/completions).
