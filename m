From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 22:07:21 +0000
Message-ID: <287609.rc1543781775@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543094428@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543094428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543781775
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +
> +  # Creates a stub package. Unchanged files from the original package are symlinked
> +  # into the package. The contents of `nix-support` are updated to reference any
> +  # replaced packages.
> +  #
> +  # Note: `env` is an attrset containing `outputs` and `dependencies`.
> +  # `dependencies` is a regex passed to sed and must be `passAsFile`.
> +  mkStub =

Considering I refer to it as a proxy package elsewhere, I’ll update this to `mkProxyPackage` for consistency.
