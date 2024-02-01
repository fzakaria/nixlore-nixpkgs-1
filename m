From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-plane: init at 0.1.0-beta.5
Date: Thu, 01 Feb 2024 17:52:17 +0000
Message-ID: <284804.rc1474876534@nixpkgs.nixlore.dev>
In-Reply-To: <284804.patch.4ccedfae09b7@nixpkgs.nixlore.dev>
References: <284804@nixpkgs.nixlore.dev> <284804.patch.4ccedfae09b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284804#discussion_r1474876534
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-plane/package.nix b/pkgs/by-name/pa/paper-plane/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  ];
> +
> +  # Workaround for the gettext-sys issue
> +  # https://github.com/Koka/gettext-rs/issues/114
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString
> +    (
> +      stdenv.cc.isClang &&
> +      lib.toInt (lib.versions.major stdenv.cc.version) >= 16

```suggestion
      lib.versionAtLeast stdenv.cc.version "16"
```

Or just drop the condition, since it's true on all platforms except Android and FreeBSD.
