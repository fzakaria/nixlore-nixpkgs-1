From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: 0.7.5 -> 0.8.0
Date: Sun, 16 Feb 2025 23:34:08 +0000
Message-ID: <382616.rc1957442945@nixpkgs.nixlore.dev>
In-Reply-To: <382616.patch.31924d36b6b6@nixpkgs.nixlore.dev>
References: <382616@nixpkgs.nixlore.dev> <382616.patch.31924d36b6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382616#discussion_r1957442945
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -7,22 +7,25 @@
> [...]
> -  # people trying it out in non-production-critical environments and reporting
> -  # any issues they run into.
> -  withGoolm ? false,
> +  # the Olm protocol instead of libolm for end-to-end encryption.
> +  # While goolm has not been audited yet and is not enabled by default upstream,
> +  # libolm is deprecated by its upstream and has a known security vulnerability,
> +  # thus blocking hydra builds.
> +  withGoolm ? true,

We should *not* be defaulting to goolm. It doesn't work. The goolm support is there as an experimental option that should not be used.

See https://github.com/mautrix/go/issues/280 for an example of a bug found when using goolm.
