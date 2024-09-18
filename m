From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Wed, 18 Sep 2024 08:43:17 +0000
Message-ID: <316252.rc1764644266@nixpkgs.nixlore.dev>
In-Reply-To: <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev> <316252.patch.0cfd2978d6b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#discussion_r1764644266
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-M6xmz7aK+NNZUDN8NJCUEODwotJ9VeY3bsueFpwjjjs=";
> +  };
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.IOKit;
> +
> +  cargoLock = {
> +    lockFile = src + "/Cargo.lock";

You need to copy upstream's `Cargo.lock` into the package's directory
```suggestion
    lockFile = ./Cargo.lock;
```

That fixed the package here.
