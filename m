From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Thu, 27 Mar 2025 20:29:19 +0000
Message-ID: <384229.rc2017558839@nixpkgs.nixlore.dev>
In-Reply-To: <384229.patch.3ab4d2791dc0@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev> <384229.patch.3ab4d2791dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#discussion_r2017558839
X-GitHub-Login: SomeoneSerge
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

Not quite clear what "these" refers to (1.24, 1.23, ...)
