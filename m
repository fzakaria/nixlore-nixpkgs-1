From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 05 Jan 2025 22:32:54 +0000
Message-ID: <369283.rc1903352133@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1903352133
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,47 @@
> [...]
> +  buildPhase = ''
> +    export BUILD_DIR=$(mktemp -d)
> +    just install $BUILD_DIR
> +  '';
> +
> +  preInstall = ''
> +    rm -rf *
> +    cp -r $BUILD_DIR/cetz/0.2.2/* .

I have the feeling that this is overly complex. Can't we simplify this?
