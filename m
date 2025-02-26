From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: TLS recommendations
Date: Wed, 26 Feb 2025 04:48:50 +0000
Message-ID: <384730.rc1970901821@nixpkgs.nixlore.dev>
In-Reply-To: <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
References: <384730@nixpkgs.nixlore.dev> <384730.patch.b3f93d7292a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384730#discussion_r1970901821
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -76,6 +77,34 @@ let
> [...]
> +              urls = [
> +                "https://ssl-config.mozilla.org/guidelines/${version}.json"
> +                "https://raw.githubusercontent.com/mozilla/ssl-config-generator/refs/tags/${git_tag}/src/static/guidelines/${version}.json"
> +              ];
> +              sha256 = "sha256:1mj2pcb1hg7q2wpgdq3ac8pc2q64wvwvwlkb9xjmdd9jm4hiyny7";
> +            }
> +            [
> +              pkgs.fetchurl

TIL: `pkgs.fetchurl` supports `urls` (aka mirrors) where `builtins.fetchurl` does not.
