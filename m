From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Wed, 03 Jul 2024 17:59:18 +0000
Message-ID: <323493.rc1664566049@nixpkgs.nixlore.dev>
In-Reply-To: <323493.rc1660093899@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev> <323493.rc1660093899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#discussion_r1664566049
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -375,6 +373,37 @@ Assuming the following directory structure, we can define `sourceRoot` and `pnpm
> [...]
> +#### Additional PNPM Commands
> +If you require setting an additional PNPM configuration setting(such as `dedupe-peer-dependents` or similar),
> +set `extraPnpmCommands` to the right commands to run. For example:
> +```nix
> +...
> +pnpmDeps = pnpm.fetchDeps {
> +  ...
> +  extraPnpmCommands = ''

> Another option, which can be implemented in addition is an interface like this:

After playing with this interface a bit I reached the conclusion that it will be a bit confusing to have one declarative argument that only fits the `pnpm.fetchDeps` arguments, and that can't be used as an attribute set argument to the `mkDerivation` builder - because it is an attribute set.

Hence I renamed the string option to `prePnpmInstall` and I'm marking this conversation as resolved.
