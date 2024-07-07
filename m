From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-node: 1.0.0-rc.11 -> 1.0.0-rc.12
Date: Sun, 07 Jul 2024 00:29:14 +0000
Message-ID: <323862.rc1667501364@nixpkgs.nixlore.dev>
In-Reply-To: <323862.patch.f27d5f0de59d@nixpkgs.nixlore.dev>
References: <323862@nixpkgs.nixlore.dev> <323862.patch.f27d5f0de59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323862#discussion_r1667501364
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
> @@ -16,23 +16,24 @@
> [...]
>    nativeCheckInputs = [ git ];
>    buildInputs = lib.optionals stdenv.buildPlatform.isDarwin [
>      darwin.apple_sdk.frameworks.Security
>    ];
>  
> -  doCheck = stdenv.hostPlatform.isLinux;
> +  # tests regularly time out on aarch64
> +  doCheck = stdenv.buildPlatform.isx86;

```suggestion
  doCheck = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86;
```

Also fails on darwin.
