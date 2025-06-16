From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: fix builds of `varnish`, `varnish77`, and `varnish60` on macOS
Date: Mon, 16 Jun 2025 09:23:59 +0000
Message-ID: <416291.rc2149464394@nixpkgs.nixlore.dev>
In-Reply-To: <416291.patch.83447b6d6857@nixpkgs.nixlore.dev>
References: <416291@nixpkgs.nixlore.dev> <416291.patch.83447b6d6857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416291#discussion_r2149464394
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -56,6 +57,30 @@ let
> [...]
> +          # Unreleased commit on master
> +          (fetchpatch2 {
> +            url = "https://github.com/varnishcache/varnish-cache/commit/a95399f5b9eda1bfdba6ee6406c30a1ed0720167.patch";
> +            hash = "sha256-T7DIkmnq0O+Cr9DTJS4/rOtg3J6PloUo8jHMWoUZYYk=";
> +          })
> +          # Fix endian.h compatibility on macOS
> +          # PR: https://github.com/varnishcache/varnish-cache/pull/4339
> +          (fetchpatch2 {

Please vendor this patch. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#patches. Same below
