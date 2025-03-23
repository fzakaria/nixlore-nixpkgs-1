From: "psentee" <psentee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hplip: fix plugin fetch
Date: Sun, 23 Mar 2025 13:06:38 +0000
Message-ID: <391529.rc2009111252@nixpkgs.nixlore.dev>
In-Reply-To: <391529.rc2007441175@nixpkgs.nixlore.dev>
References: <391529@nixpkgs.nixlore.dev> <391529.rc2007441175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391529#discussion_r2009111252
X-GitHub-Login: psentee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -45,6 +45,10 @@ let
>    plugin = fetchurl {
>      url = "https://developers.hp.com/sites/default/files/${pname}-${version}-plugin.run";
>      hash = "sha256-Hzxr3SVmGoouGBU2VdbwbwKMHZwwjWnI7P13Z6LQxao=";
> +    curlOptsList = [

1. Updated to fetch plugin from the openprinting.org mirror, thanks for pointing it out
2. Modified plugin to be conditionally included in `srcs`. Adds a little bit of complexity (and made me learn more about `unpackPhase` and stdenv hooks), but seems worth it: from package user's perspective it seems to be least surprising. With `withPlugin = true;` the plugin source is both visible and overrideable like any other source, and it's being unpacked like any other source. When `withPlugin` is false, there's no trace of the plugin: `srcs` is only the open source tarball, `unpackCmd` is empty, and (as before) `postInstall` doesn't have the plugin section.
