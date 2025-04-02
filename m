From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: write down toolchain/builder upgrade policy; introduce go_latest/buildGoLatestModule
Date: Wed, 02 Apr 2025 13:22:41 +0000
Message-ID: <384229.rc2024821853@nixpkgs.nixlore.dev>
In-Reply-To: <384229.rc2024805855@nixpkgs.nixlore.dev>
References: <384229@nixpkgs.nixlore.dev> <384229.rc2024805855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384229#discussion_r2024821853
X-GitHub-Login: katexochen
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

Thanks for coming back to this. I think the confusion here is that you expect some kind of _explicit_ expression of a package _set_, but what is actually meant here is an implicit notation/naming of a number of packages that require go_latest to work properly, nothing more. This is just for the sake of being able to talk about these packages and not represented on the nix level in any way.

Maybe it is all in all more confusing to introduce these in such a formal way, and I should just skip on it.

Also, I note that `set` is used at the beginning of the paragraph, which suggests it is an nix attribute set, but it isn't. I removed the word `set` from the last sentence in my fixup but overlooked it at the beginning.
