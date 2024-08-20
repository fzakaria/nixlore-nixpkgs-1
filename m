From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goutline: init at 1.0.1
Date: Tue, 20 Aug 2024 19:56:08 +0000
Message-ID: <334258.rc1723907513@nixpkgs.nixlore.dev>
In-Reply-To: <334258.patch.de6684843215@nixpkgs.nixlore.dev>
References: <334258@nixpkgs.nixlore.dev> <334258.patch.de6684843215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334258#discussion_r1723907513
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goutline/package.nix b/pkgs/by-name/go/goutline/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-YZM+pQobuFGlxX+t1rgiM8JMc4n1AWveQr0W3LE9yPc=";
> +    postFetch = ''
> +      export GOCACHE=$TMPDIR/go-build
> +      export GOPATH=$TMPDIR/go
> +      export GOMODCACHE=$TMPDIR/go/pkg/mod
> +      cd $out
> +      ${pkgs.go}/bin/go mod init github.com/1pkg/goutline
> +      ${pkgs.go}/bin/go mod tidy

This is the only place in Nixpkgs where I could find a need for this, so I suspect other places that might have done this instead used a patch or upstreamed a change to the package that added go module support.

Nonetheless, since you've got this working this way, you could refer to the executable of the `go` tool like this:
```suggestion
      ${lib.getExe go} mod init github.com/1pkg/goutline
      ${lib.getExe go} mod tidy
```
