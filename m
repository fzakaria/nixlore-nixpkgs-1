From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: dlopen libsoup_3 with an absolute path
Date: Mon, 25 Dec 2023 23:55:54 +0000
Message-ID: <276408.rc1436168234@nixpkgs.nixlore.dev>
In-Reply-To: <276408.rc1436159734@nixpkgs.nixlore.dev>
References: <276408@nixpkgs.nixlore.dev> <276408.rc1436159734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276408#discussion_r1436168234
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -143,6 +153,8 @@ stdenv.mkDerivation rec {
>      libjack2
>    ];
>  
> +  propagatedBuildInputs = libsoup_3.propagatedUserEnvPackages;

Ah, it is actually `passthru.propagatedUserEnvPackages` not `propagatedUserEnvPkgs` so that does not do anything at all, opened a [PR to remove it](https://github.com/NixOS/nixpkgs/pull/276813). The latter would cause an infinite recursion since it just adds a reference to the listed derivations to `$out/nix-support/propagated-user-env-packages`, where `nix-env` (and apparently [also `nix shell` now](https://github.com/NixOS/nix/blob/e23983db824f9ea0ecdb6cab3739232b2554f2f5/doc/manual/src/release-notes/rl-2.1.md?plain=1#L35)).

> this seems not ideal as that requires adding glib-networking to the 500-1000 packages that are using gstreamer. if a leaf package forgets to add it there is no hard failure. things work as long as there isn't https or proxies (?) used.

I would expect most packages would not need networking, and if they do, it is an easy fix.

> except for the infinite recursion problem. from grepping around in the libsoup and glib source it is not clear to me how it is getting loaded

If you look use `--show-trace` as recommended by the error, you will get the following chain:

- libsoup-3.4.4
- glib-networking-2.78.0
- libproxy-0.4.18
- networkmanager-1.44.2
- fix-paths.patch
- openconnect-9.12
- stoken-0.93
- gtk+3-3.24.38
- tracker-3.6.0

This cycle should disappear after #272353 is merged.
