From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] foot: misc improvements / fixes
Date: Wed, 31 Jan 2024 18:39:15 +0000
Message-ID: <285325.rc1473300052@nixpkgs.nixlore.dev>
In-Reply-To: <285325.patch.8c71a4805770@nixpkgs.nixlore.dev>
References: <285325@nixpkgs.nixlore.dev> <285325.patch.8c71a4805770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285325#discussion_r1473300052
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
> @@ -165,10 +165,10 @@ stdenv.mkDerivation {
>      meson configure -Db_pgo=generate
>      ninja
>      # make sure there is _some_ profiling data on all binaries
> +    ninja test

`ninja test` is just a wrapper around `meson test`, so it probably makes slightly more sense to use the latter (which has various options that can't be passed through ninja).  It's what we do in the setup hooks.
