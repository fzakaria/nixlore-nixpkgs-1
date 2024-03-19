From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Tue, 19 Mar 2024 12:26:54 +0000
Message-ID: <295600.rc1530265527@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1527201637@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1527201637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1530265527
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    grpc
> +    protobuf
> +    zlib
> +    gtest
> +    sentry-native
> +  ];
> +
> +  sourceRoot = "source/internal/frontend/bridge-gui";

Thanks, since I'm using `finalAttrs` it would actually be

```nix
sourceRoot = "${finalAttrs.src.name}/internal/frontend/bridge-gui";
```

The derivation so far worked because `${finalAttrs.src.name}` happened to be `"source"`. Using `"source/internal/frontend/bridge-gui"` is simpler and more readable, but I'm happy to use the safer and more future-proof (CLI's `src.name` might change) `${finalAttrs.src.name}`.
