From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: adopt and rewrite (staging)
Date: Sat, 19 Oct 2024 00:03:11 +0000
Message-ID: <347958.rc1807114784@nixpkgs.nixlore.dev>
In-Reply-To: <347958.rc1797543376@nixpkgs.nixlore.dev>
References: <347958@nixpkgs.nixlore.dev> <347958.rc1797543376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347958#discussion_r1807114784
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -22,21 +27,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    configureFlags = [
> -    # Look for 'sysless' in /etc.
> -    "--sysconfdir=/etc"
> -    "--with-regex=pcre2"
> -  ] ++ lib.optional withSecure "--with-secure";
> +    "--sysconfdir=/etc" # Look for 'sysless' in /etc
> +    (lib.withFeatureAs true "regex" "pcre2")
> +    (lib.withFeature withSecure "secure")

Well, this PR changes nothing when compared to the previous one.
At most it includes a `"--with-secure-no"` flag.

Ah, and strictDeps!
