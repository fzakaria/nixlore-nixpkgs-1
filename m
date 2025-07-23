From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elixir-ls: fix elixir stdlib code detection, elixir: fix deterministic builds and 1.17 max OTP
Date: Wed, 23 Jul 2025 13:33:50 +0000
Message-ID: <423588.rc2225636431@nixpkgs.nixlore.dev>
In-Reply-To: <423588.rc2223741262@nixpkgs.nixlore.dev>
References: <423588@nixpkgs.nixlore.dev> <423588.rc2223741262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423588#discussion_r2225636431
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

> I've used these changes without issues though. Do you have a reproducer?

I'm more curious what impurity made it work for you, since there is no codepath that uses the .beam built here, it always uses the one re-downloaded into the mix home path, without the `1216.patch` we need.
