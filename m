From: "km-clay" <km-clay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Sun, 20 Oct 2024 06:56:19 +0000
Message-ID: <348639.rc1807677045@nixpkgs.nixlore.dev>
In-Reply-To: <348639.rc1807320413@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev> <348639.rc1807320413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#discussion_r1807677045
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    export GOCACHE=$PWD/.cache/go-build
> +    export GOPATH=$PWD
> +    go install ./cmd/cy/
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 -t $out/bin $GOPATH/bin/cy
> +  '';

Just rebased, added the hooks and switched to buildGoModule
