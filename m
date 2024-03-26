From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Tue, 26 Mar 2024 18:00:33 +0000
Message-ID: <298048.rc1539841844@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1539841844
X-GitHub-Login: Mintsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  inherit version;
> +  pname = "limine";
> +  # We don't use the Git source but the release tarball, as the source has a
> +  # `./bootstrap` script performing non-standard network access to download
> +  # resources (a custom Git submodule-like replacement). Packaging this in Nix
> +  # is very cumbersome compared to using the release tarball, where the
> +  # `./bootstrap` step was already executed and we can `./configure` right
> +  # away.

My personal opinion is that this comment is overly noisy... The standard way to build autotools software as an end user is to fetch the release tarball... this is not unusual. Just like it is not unusual for `./bootstrap` or `./autogen.sh` to perform extra duties that may involve network access.
