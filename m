From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 11:58:41 +0000
Message-ID: <353630.rc1832560558@nixpkgs.nixlore.dev>
In-Reply-To: <353630.patch.b00e0d4b1d27@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev> <353630.patch.b00e0d4b1d27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#discussion_r1832560558
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/package.nix b/pkgs/by-name/ze/zellij/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      --replace-fail 'isahc = "1.7.2"' 'isahc = { version = "1.7.2", default-features = false, features = ["http2", "text-decoding"] }'
> +  '';
> +
> +  nativeBuildInputs = [
> +    mandown
> +    installShellFiles
> +    pkg-config
> +    (lib.getDev curl)

I think we can go with this for now, but I think cross-compilation might be broken.

1. curl-sys uses https://docs.rs/pkg-config/latest/pkg_config/#cross-compilation, which seems to require setting certain environment variables for cross-compilation use case.
2. we need it to use at build-time the .pc files from curl used at runtime, so how do we do that?

I don't have enough experience in cross-compilation to know how to do this. Maybe @Artturin or someone else can help out here (perhaps as a follow up to this PR)?

Note: This is technically not needed on Darwin since pkg-config is not used on Darwin to find `curl`. It does seem to be used on Darwin and all platforms to find OpenSSL.
