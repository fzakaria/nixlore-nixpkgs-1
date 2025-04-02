From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Wed, 02 Apr 2025 13:41:41 +0000
Message-ID: <384229.rc2024857499@nixpkgs.nixlore.dev>
In-Reply-To: <384229.rc2024805855@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev> <384229.rc2024805855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#discussion_r2024857499
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/README.md b/pkgs/build-support/go/README.md
> @@ -0,0 +1,44 @@
> [...]
> +There are however Go packages depending on internal APIs of the toolchain/runtime/stdlib that are not covered by the Go compatibility promise.
> +These packages may break on toolchain updates.
> +We name packages that (often) break on toolchain updates `toolchain-breaking`.
> +
> +There is another set of packages that depends on the toolchain, but in another way:
> +Packages providing development support for the Go language (like `gopls`, `golangci-lint`,...) must be compiled with the version they should be used for.
> +If `gopls` is compiled for Go 1.23, it won't work for projects that require Go 1.24.
> +We name packages that must be built with the latest toolchain to work as expected `toolchain-latest`.

Oh, so it's like

> **Definition(a "toolchain-latest" package)** ...is a package that can only be built against the latest toolchain?

or

> **Definition.** We call a package **"toolchain-latest"** if ...
