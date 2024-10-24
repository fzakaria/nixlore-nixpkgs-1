From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: adopt and rewrite (staging)
Date: Thu, 24 Oct 2024 12:26:50 +0000
Message-ID: <347958.rc1814880217@nixpkgs.nixlore.dev>
In-Reply-To: <347958.rc1797543376@nixpkgs.nixlore.dev>
References: <347958@nixpkgs.nixlore.dev> <347958.rc1797543376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347958#discussion_r1814880217
X-GitHub-Login: tomfitzhenry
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

This PR should be fine, now that https://github.com/NixOS/nixpkgs/pull/350108 has been merged. If you rebase to master, we should see the Github checks now pass.
