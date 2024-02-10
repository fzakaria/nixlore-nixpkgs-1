From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add support for upholds and upheldBy
Date: Sat, 10 Feb 2024 17:53:32 +0000
Message-ID: <287743.rc1485208609@nixpkgs.nixlore.dev>
In-Reply-To: <287743.patch.fd5664871fb3@nixpkgs.nixlore.dev>
References: <287743@nixpkgs.nixlore.dev> <287743.patch.fd5664871fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287743#discussion_r1485208609
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -147,6 +156,20 @@ in rec {
> [...]
> +          Configures dependencies similar to Wants=, but as long as this unit is up, all units
> +          listed in Upholds= are started whenever found to be inactive or failed, and no job is
> +          queued for them. While a Wants= dependency on another unit has a one-time effect when
> +          this units started, a Upholds= dependency on it has a continuous effect, constantly
> +          restarting the unit if necessary. This is an alternative to the Restart= setting of
> +          service units, to ensure they are kept running whatever happens. The restart happens
> +          without delay, and usual per-unit rate-limit applies.
> +        '';

I don't think copying the man page is a good idea. We don't do that for other systemd options, and it could easily get out of sync as systemd updates its documentation. It'd be better to just refer to the man page.
