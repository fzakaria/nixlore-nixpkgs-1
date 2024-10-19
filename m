From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.0.0
Date: Sat, 19 Oct 2024 13:02:27 +0000
Message-ID: <348639.rc1807320413@nixpkgs.nixlore.dev>
In-Reply-To: <348639.patch.b7a9da6a9131@nixpkgs.nixlore.dev>
References: <348639@nixpkgs.nixlore.dev> <348639.patch.b7a9da6a9131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348639#discussion_r1807320413
X-GitHub-Login: FliegendeWurst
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

Add `runHook preBuild` `runHook postBuild` to buildPhase, and similar for installPhase.

Is there a reason the package does not use `buildGoModule`?
