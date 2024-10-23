From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Wed, 23 Oct 2024 17:50:32 +0000
Message-ID: <349861.rc1813273305@nixpkgs.nixlore.dev>
In-Reply-To: <349861.patch.b44ec15ebc3d@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev> <349861.patch.b44ec15ebc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#discussion_r1813273305
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19213,6 +19213,18 @@ with self; {
> [...]
> +      (fetchpatch {
> +        name = "enable-newer-sha-algorithms.patch";
> +        url = "https://raw.githubusercontent.com/openbsd/ports/refs/heads/master/net/p5-Net-SNMP/patches/patch-lib_Net_SNMP_Security_USM_pm";
> +        hash = "sha256-eDfXyYFFvMDQk8xlE6/w3ZWht4E5oupAOpING8cOyRY=";
> +        postFetch = ''
> +          substituteInPlace $out \
> +            --replace "--- lib/Net/SNMP/Security/USM.pm.orig" "--- a/lib/Net/SNMP/Security/USM.pm" \
> +            --replace "+++ lib/Net/SNMP/Security/USM.pm" "+++ b/lib/Net/SNMP/Security/USM.pm"

This looks like a reasonable solution, consider using `--replace-fail` so the replace will fail in case it doesn't actually replace anything

```suggestion
            --replace-fail "--- lib/Net/SNMP/Security/USM.pm.orig" "--- a/lib/Net/SNMP/Security/USM.pm" \
            --replace-fail "+++ lib/Net/SNMP/Security/USM.pm" "+++ b/lib/Net/SNMP/Security/USM.pm"
```
