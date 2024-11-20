From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: add hyper support
Date: Wed, 20 Nov 2024 12:59:42 +0000
Message-ID: <357552.rc1850276069@nixpkgs.nixlore.dev>
In-Reply-To: <357552.patch.97a7d87cdeea@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev> <357552.patch.97a7d87cdeea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552#discussion_r1850276069
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhyper/package.nix b/pkgs/by-name/li/libhyper/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +        ++ lib.optional http1Support "http1"
> +        ++ lib.optional http2Support "http2"
> +        ++ lib.optional serverSupport "server"
> +    )
> +    ++ lib.optional tracingSupport "tracing";
> +
> +  # Tests require the (equivalent to the) full feature set at minimum
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && isFull;

```suggestion
  doCheck = isFull;
```

AFAIK, `stdenv.buildPlatform.canExecute stdenv.hostPlatform` is already added on top of it.
