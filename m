From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Fri, 28 Mar 2025 13:08:29 +0000
Message-ID: <384229.rc2018626511@nixpkgs.nixlore.dev>
In-Reply-To: <384229.rc2017558839@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev> <384229.rc2017558839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#discussion_r2018626511
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/README.md b/pkgs/build-support/go/README.md
> @@ -0,0 +1,42 @@
> [...]
> +There are however Go packages depending on internal APIs of the toolchain/runtime/stdlib that are not covered by the Go compatibility promise.
> +These packages may break on toolchain updates.
> +We name these packages `toolchain-breaking`.
> +
> +There is another set of packages that depends on the toolchain, but in another way:
> +Packages providing development support for the Go language (like `gopls`, `golangci-lint`,...) must be compiled with the version they should be used for.
> +If `gopls` is compiled for Go 1.23, it won't work for projects that require Go 1.24.
> +We name these packages `toolchain-latest`.

I tried to clarify this. "these" aren't the Go toolchains (1.24,1.23,..) in this case, but the packages depending on being built with the latest version (whatever version that currently is).
