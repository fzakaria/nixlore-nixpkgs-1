From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: init at 3.38.0
Date: Wed, 16 Oct 2024 08:08:40 +0000
Message-ID: <348717.rc1802574969@nixpkgs.nixlore.dev>
In-Reply-To: <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
References: <348717@nixpkgs.nixlore.dev> <348717.patch.8a103a32b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348717#discussion_r1802574969
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "-X github.com/alist-org/alist/v3/internal/conf.GitCommit=${version}"
> +    "-X github.com/alist-org/alist/v3/internal/conf.Version=${version}"
> +    "-X github.com/alist-org/alist/v3/internal/conf.WebVersion=${version}"
> +  ];
> +
> +  preConfigure = ''
> +    # build sandbox do not provide network
> +    rm pkg/aria2/rpc/client_test.go pkg/aria2/rpc/call_test.go

It is better to use `checkFlags` to skip certain tests.

```nix
  checkFlags =
    let
      # Skip tests that require network access
      skippedTests = [
        "TestHTTPAll"
        "TestWebsocketAll"
        "TestWebsocketCaller"
      ];
    in
    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

```

https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests
