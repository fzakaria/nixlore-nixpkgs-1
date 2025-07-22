From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elixir-ls: fix elixir stdlib code detection, elixir: fix deterministic builds and 1.17 max OTP
Date: Tue, 22 Jul 2025 20:16:21 +0000
Message-ID: <423588.rc2223741262@nixpkgs.nixlore.dev>
In-Reply-To: <423588.patch.2b32c9ad86f4@nixpkgs.nixlore.dev>
References: <423588@nixpkgs.nixlore.dev> <423588.patch.2b32c9ad86f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423588#discussion_r2223741262
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/elixir-ls/launch.sh.patch b/pkgs/development/beam-modules/elixir-ls/launch.sh.patch
> @@ -0,0 +1,169 @@
> [...]
> ++SCRIPT=$(readlink -f "$0")
> ++SCRIPTPATH=$(dirname "$SCRIPT")/../libexec
> +
> + export MIX_ENV=prod
> + # Mix.install prints to stdout and reads from stdin
> + # we need to make sure it doesn't interfere with LSP/DAP
> +-echo "" | elixir "$SCRIPTPATH/quiet_install.exs" >/dev/null || exit 1
> ++echo "" | @elixir@/bin/elixir "$SCRIPTPATH/quiet_install.exs" >/dev/null || exit 1

Ok, this line is weird.

By default, it will use `hex` to fetch the source again, and run with that instead of anything from Nixpkgs' package.

With `ELS_LOCAL=1` it will run the interpreter in the project in `$store/libexec/../`, which will fail.

What exactly are we attempting to do here?
