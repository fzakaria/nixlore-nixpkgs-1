From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 15:47:39 +0000
Message-ID: <265857.rc1385143802@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1384702002@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1384702002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1385143802
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/http3-ytproxy/package.nix b/pkgs/by-name/ht/http3-ytproxy/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      substituteInPlace go.mod \
> +        --replace 'go 1.16' 'go 1.20'
> +      go mod tidy
> +    '';
> +    postInstall = ''
> +      cp go.mod "$out/go.mod"
> +    '';
> +  };

At least the `go mod tidy` is required to run in `preBuild` instead of `postPatch` as `$GOCACHE` and `$GOPATH` are only set in the `configurePhase`, so the earliest we could run `go mod tidy` is in `postConfigure`.
The version bump is necessary as some dependencies don't compile with version 1.16. This entire hack is only required because `lucas-clemente/quic-go` was renamed to `quic-go/quic-go` and the latest version available with the old name doesn't support being compiled with anything newer than Go 1.19, forcing us to use the newer module and bump the Go version to something closer to what we're compiling with.
