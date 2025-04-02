From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana-agent: remove
Date: Wed, 02 Apr 2025 22:26:04 +0000
Message-ID: <395514.rc2025685078@nixpkgs.nixlore.dev>
In-Reply-To: <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
References: <395514@nixpkgs.nixlore.dev> <395514.patch.28b1639d5790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395514#discussion_r2025685078
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -54,6 +54,12 @@
>  - [testers.shellcheck](https://nixos.org/manual/nixpkgs/unstable/#tester-shellcheck) now warns when `name` is not provided.
>    The `name` argument will become mandatory in a future release.
>  
> +- `grafana-agent` and `services.grafana-agent` have been removed in favor of
> +  Grafana Alloy (`grafana-alloy` and `services.alloy`), as they depend on an EOL compiler version
> +  and will become EOL during the 25.05 lifecycle.
> +  Grafana recommends migrating to `grafana-alloy` (`services.alloy`).
> +  See https://grafana.com/docs/alloy/latest/set-up/migrate/ for details.

I forgot that `nix-build nixos/release.nix -A manual.x86_64-linux` wants URLs to be wrapped in `<>` in order to render them as links instead of literal text.

Other entries have the same issue, so this something for the release editors to fix before release.
Not worth another review cycle.

The eval errors below work as they should.
