From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustPlatform.fetchCargoTarball: support pname+version
Date: Thu, 05 Sep 2024 16:50:45 +0000
Message-ID: <332975.rc1745875240@nixpkgs.nixlore.dev>
In-Reply-To: <332975.rc1745787466@nixpkgs.nixlore.dev>
References: <332975@nixpkgs.nixlore.dev> <332975.rc1745787466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332975#discussion_r1745875240
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -1,116 +1,150 @@
> [...]
> +
> +      if [[ -n "$NIX_CRATES_INDEX" ]]; then
> +      cat >$CARGO_HOME/config.toml <<EOF
> +      [source.crates-io]
> +      replace-with = 'mirror'
> +      [source.mirror]
> +      registry = "$NIX_CRATES_INDEX"
> +      EOF

Wow, load-bearing odd indentation. Thanks Bash.
