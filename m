From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: add u2f support
Date: Fri, 24 Jan 2025 07:06:13 +0000
Message-ID: <375966.rc1928184538@nixpkgs.nixlore.dev>
In-Reply-To: <375966.rc1926760171@nixpkgs.nixlore.dev>
References: <375966@nixpkgs.nixlore.dev> <375966.rc1926760171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375966#discussion_r1928184538
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libu2f-emu/package.nix b/pkgs/by-name/li/libu2f-emu/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl.dev
> +    gtest
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";

The upstream has issues disabled, and I don't know enough openssl to fix it myself. Maybe I can ping @eveldun like this?

The issue is that openssl3 deprecated some low-level functions that the project uses.
