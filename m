From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] miniforge: added default.nix
Date: Thu, 26 Dec 2024 18:57:30 +0000
Message-ID: <368381.rc1898065641@nixpkgs.nixlore.dev>
In-Reply-To: <368381.patch.4e99293d5f3e@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev> <368381.patch.4e99293d5f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381#discussion_r1898065641
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r * $out/
> +    ln -s $out/miniforge3/bin/conda $out/bin/miniforge-conda
> +  '';
> +
> +  meta = with lib; {

Avoid `with lib;` antipattern, https://github.com/NixOS/nixpkgs/issues/208242
