From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] opensmtpd-extras: drop in favor of standalone filters
Date: Sat, 26 Apr 2025 08:44:06 +0000
Message-ID: <376913.rc2061226698@nixpkgs.nixlore.dev>
In-Reply-To: <376913.patch.b961b7312af6@nixpkgs.nixlore.dev>
References: <376913@nixpkgs.nixlore.dev> <376913.patch.b961b7312af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376913#discussion_r2061226698
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd-table-ldap/package.nix b/pkgs/by-name/op/opensmtpd-table-ldap/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  preConfigure = ''
> +    sh bootstrap
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.opensmtpd.org/";
> +    description = "ldap table for the OpenSMTPD mail server";
> +    license = licenses.mit;

How did you conclude this was the MIT license? It's not explicitly said anywhere, but the license in the source files seems to be the OpenBSD license, which is almost the same as the ISC license, except for 1 word.

https://en.wikipedia.org/wiki/ISC_license

Since there is no openbsd license, I'd go with `licenses.isc`?
