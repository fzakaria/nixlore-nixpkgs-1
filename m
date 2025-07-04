From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bevy-cli, bevy]: init at 0-unstable-cli-v0.1.0-alpha.1
Date: Fri, 04 Jul 2025 15:09:12 +0000
Message-ID: <411755.rc2185605850@nixpkgs.nixlore.dev>
In-Reply-To: <411755.rc2184292273@nixpkgs.nixlore.dev>
References: <411755@nixpkgs.nixlore.dev> <411755.rc2184292273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411755#discussion_r2185605850
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy-cli/package.nix b/pkgs/by-name/be/bevy-cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  llvmPackages,
> +  wasm-pack,
> +  binaryen,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "bevy_cli";
> +  version = "cli-v0.1.0-alpha.1";

There are two tags with 0.1.0, but they are different packages, **even if they live on the same repo**.
And besides right now they coincide on the base version number, the tag is there to differentiate both packages.

I'm trying to understand, but there's seems no need for that _compromise_

[`bevy_lint` - v0.1.0](https://github.com/TheBevyFlock/bevy_cli/releases/tag/lint-v0.1.0)
tag: lint-v0.1.0

[`bevy_cli` - v0.1.0-alpha.1](https://github.com/TheBevyFlock/bevy_cli/releases/tag/cli-v0.1.0-alpha.1)
tag: cli-v0.1.0-alpha.1

***

As it is also specified in their docs:
https://thebevyflock.github.io/bevy_cli/

> This is the combined documentation for the prototype Bevy CLI and Bevy Linter projects
> ...
> To get started, take a look about the about pages for one of the tools:
> [Bevy CLI (Alpha)](https://thebevyflock.github.io/bevy_cli/cli/index.html)
> [Bevy Linter](https://thebevyflock.github.io/bevy_cli/linter/index.html)

> The CLI has 1st-party support for [bevy_lint](https://thebevyflock.github.io/bevy_cli/linter/index.html), the static analysis tool that checks over your code.
> `bevy lint`
> If you do not [have the linter installed already](https://thebevyflock.github.io/bevy_cli/linter/install.html), the CLI can install it for you when you first run the command.

Two similar but different tools.
