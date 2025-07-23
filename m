From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elixir-ls: fix elixir stdlib code detection, elixir: fix deterministic builds and 1.17 max OTP
Date: Wed, 23 Jul 2025 17:06:55 +0000
Message-ID: <423588.rc2226187619@nixpkgs.nixlore.dev>
In-Reply-To: <423588.rc2223741262@nixpkgs.nixlore.dev>
References: <423588@nixpkgs.nixlore.dev> <423588.rc2223741262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423588#discussion_r2226187619
X-GitHub-Login: adamcstephens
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

I understand the problem now, but it's still not clear to me why it worked on my machine.

Anyway, can you try this PR? https://github.com/NixOS/nixpkgs/pull/427805
