From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llmx: init at 0.0.21a0
Date: Thu, 23 May 2024 13:19:42 +0000
Message-ID: <312953.rc1611684488@nixpkgs.nixlore.dev>
In-Reply-To: <312953.patch.37a42999fc81@nixpkgs.nixlore.dev>
References: <312953@nixpkgs.nixlore.dev> <312953.patch.37a42999fc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312953#discussion_r1611684488
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llmx/default.nix b/pkgs/development/python-modules/llmx/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    ++ lib.optionals withWeb [
> +      fastapi
> +      uvicorn
> +    ]
> +    ++ lib.optionals withTransformers [
> +      transformers
> +      accelerate
> +    ];

Remove `withWeb` and `withTransformers` and use `optional-dependencies` please. With `optional-dependencies` will consumers be able to pull what they need `++ llmx.optional-dependencies.web` or `++ llmx.optional-dependencies.transformers`.

```suggestion
    ];

  passthru.optional-dependencies = {
    web = [
       fastapi
       uvicorn
    ];
    transformers = [
      accelerate
      transformers
    ] ++ transformers.optional-dependencies.torch;
  };
```
