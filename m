From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Sat, 22 Feb 2025 14:07:53 +0000
Message-ID: <384229.rc1966521569@nixpkgs.nixlore.dev>
In-Reply-To: <384229.rc1966519519@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev> <384229.rc1966519519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#discussion_r1966521569
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/README.md b/pkgs/build-support/go/README.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +Go only ever has two supported toolchains. With a new minor release, the second last Go toolchain is automatically end of life, meaning it won't receive security updates anymore.
> +
> +Based on this, we align on the following policy for toolchain/builder upgrades:
> +
> +1. Toolchain (the `go` package) and builder (`buildGoModule`) are upgraded to the latest minor release of Go as soon as it is released.
> +
> +2. Packages in `toolchain-latest` SHOULD NOT pin a toolchain version.

Hm, I see your point, but how do we coordinate that? I think from a Go teams perspective, the package maintainers are responsible to update in time.

Does golangci-lint break if compiled for with a newer Go toolchain before the updated? Or does it just not provide the needed support for that language version?
