From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Mon, 10 Mar 2025 23:11:11 +0000
Message-ID: <369346.rc1988138584@nixpkgs.nixlore.dev>
In-Reply-To: <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev> <369346.patch.1ede86c7a314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#discussion_r1988138584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/anytype-heart/default.nix b/pkgs/by-name/an/anytype/anytype-heart/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    {
> +      # https://github.com/anyproto/anytype-heart/blob/f33a6b09e9e4e597f8ddf845fc4d6fe2ef335622/pkg/lib/localstore/ftsearch/ftsearchtantivy.go#L3
> +      x86_64-linux = "linux-amd64-musl";
> +      aarch64-linux = "linux-arm64-musl";
> +      x86_64-darwin = "darwin-amd64";
> +      aarch64-darwin = "darwin-arm64";
> +    }
> +    .${stdenv.hostPlatform.system};

This is missing an or throw otherwise we get a syntax error on other platforms.
