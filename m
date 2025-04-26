From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] opensmtpd-extras: drop in favor of standalone filters
Date: Sat, 26 Apr 2025 08:45:56 +0000
Message-ID: <376913.rc2061226923@nixpkgs.nixlore.dev>
In-Reply-To: <376913.patch.b961b7312af6@nixpkgs.nixlore.dev>
References: <376913@nixpkgs.nixlore.dev> <376913.patch.b961b7312af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376913#discussion_r2061226923
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensmtpd-table-ldap/package.nix b/pkgs/by-name/op/opensmtpd-table-ldap/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "opensmtpd-table-ldap";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenSMTPD";
> +    repo = "table-ldap";
> +    rev = finalAttrs.version;

Those repos seem to have tags, so this is better:

```suggestion
    tag = finalAttrs.version;
```
