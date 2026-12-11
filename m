From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: correctly escape CPE strings
Date: Fri, 11 Dec 2026 18:58:12 +0000
Message-ID: <600947.rc4892449676@nixpkgs.nixlore.dev>
In-Reply-To: <600947.patch.7910f142dd27@nixpkgs.nixlore.dev>
References: <600947@nixpkgs.nixlore.dev> <600947.patch.7910f142dd27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600947#discussion_r4892449676
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211185812.ZCXZyDfb8keWlgFc1kpcUUIPR3v5FYJ9_y8hJkmWitY@z>

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -437,7 +437,11 @@ let
>        target_hw,
>        other,
>      }:
> -    "cpe:2.3:${part}:${vendor}:${product}:${version}:${update}:${edition}:${language}:${sw_edition}:${target_sw}:${target_hw}:${other}";
> +    let
> +      # Note: `-`, `_`, and `.` don't need escaping, `:` is the delimiter, and `*` is a frequently used wildcard.
> +      escapeFormattedString = lib.escape (lib.stringToCharacters "`~!@#$%^&()+=[]{}'\",<>?/\\;|");

Nit: we should move this higher up, so it's only evaluated once for the entire file. We also inherit all values from `lib` in this file for performance reasons.
