From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Tue, 09 Jan 2024 19:42:28 +0000
Message-ID: <267064.rc1446524454@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1438918523@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1438918523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1446524454
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitbox/default.nix b/pkgs/applications/blockchains/bitbox/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    ln -s ${web} frontends/web/build
> +    export GOCACHE=$TMPDIR/go-cache
> +    make -C frontends/qt/server linux
> +    make -C frontends/qt base

734649a0811e86d4a1beaf1b0f4702a830f0559d.

I cannot use the toplevel make because i'm using different builders for different parts of the app, namely `buildNpmPackage` for the web part and `mkDerivation` for the Go library and the Qt frontend.
