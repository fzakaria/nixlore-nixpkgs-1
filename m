From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 15 Jan 2025 15:57:10 +0000
Message-ID: <265771.rc1916918353@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1916884736@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1916884736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1916918353
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,168 @@
> [...]
> +  glib-networking,
> +  gst_all_1,
> +  libayatana-appindicator,
> +  nodejs,
> +  openssl,
> +  pkg-config,
> +  yq-go,
> +  pnpm,

Unfortunately no.

The format how pnpm stores packages has changed, therefore the pnpm hash will change as well.
And while trying to update a package to use `pnpm_10`, I ran into a few issues, because the lockfile version was too old.

In order to use `pnpm_10`, preferably we should wait until upstream updates their lockfile version, currently it's 9.0: https://github.com/SpikeHD/Dorion/blob/75766694deb9c11b9a990ec948be4034e0db4a67/pnpm-lock.yaml#L1.
