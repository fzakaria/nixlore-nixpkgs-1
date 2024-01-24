From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckstation: unstable-2023-09-30 -> 0.1-6292
Date: Wed, 24 Jan 2024 16:12:46 +0000
Message-ID: <277565.rc1465170419@nixpkgs.nixlore.dev>
In-Reply-To: <277565.rc1457215866@nixpkgs.nixlore.dev>
References: <277565@nixpkgs.nixlore.dev> <277565.rc1457215866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277565#discussion_r1465170419
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -110,14 +89,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        vulkan-loader
> +      ] ++ cubeb.passthru.backendLibs);
> +    in [
> +      "--prefix LD_LIBRARY_PATH : ${libPath}"
> +    ];
> +
> +  # https://github.com/stenzek/duckstation/blob/master/scripts/appimage/apprun-hooks/default-to-x11.sh
> +  # Can't avoid the double wrapping, the binary wrapper from qtWrapperArgs doesn't support --run

I read the small words.
And, seriously, the "no one said this to me before" is a bad argument, especially in a codebase with sudden changes like Nixpkgs.

> Also instead of adding a new magic variable which does things, why can't we tell people to just export QT_QPA_PLATFORM=xcb for duckstation? That would avoid the problem entirely.

I think it would be a serious problem of usability. Yes, we Nixpkgs users are usually a well-informed people, however things like "extra preparation steps" are too much to require, since

1. Other distros rarely worry about those things
2. export variables can affect more than the running program, breaking one of the main flagships of Nixpkgs - the sandbox
3. it is easy to forget to undo the exports, or even why they were made in the first place
