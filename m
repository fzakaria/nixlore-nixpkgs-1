From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Mon, 11 Nov 2024 08:23:05 +0000
Message-ID: <354969.rc1836120481@nixpkgs.nixlore.dev>
In-Reply-To: <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1836120481
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -180,10 +191,13 @@ goBuild {
> [...]
>      # build llama.cpp libraries for ollama
> -    go generate ./...
> +    make -j 5
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/lib
> +    cp -r dist/linux-amd64/lib/* $out/lib/

TODO: need to cp for differnt arch.
