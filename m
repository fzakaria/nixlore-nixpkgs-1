From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Wed, 23 Oct 2024 17:49:34 +0000
Message-ID: <349861.rc1813272089@nixpkgs.nixlore.dev>
In-Reply-To: <349861.patch.b44ec15ebc3d@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev> <349861.patch.b44ec15ebc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#discussion_r1813272089
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -19213,6 +19213,18 @@ with self; {
>        url = "mirror://cpan/authors/id/D/DT/DTOWN/Net-SNMP-v6.0.1.tar.gz";
>        hash = "sha256-FMN7wcuz883H1sE+DyeoWfFM3P1epUoEZ6iLwlmwt0E=";
>      };
> +    patches = [
> +      (fetchpatch {
> +        name = "enable-newer-sha-algorithms.patch";
> +        url = "https://raw.githubusercontent.com/openbsd/ports/refs/heads/master/net/p5-Net-SNMP/patches/patch-lib_Net_SNMP_Security_USM_pm";

The URL here should be pinned to a commit, maybe:
```suggestion
        url = "https://raw.githubusercontent.com/openbsd/ports/ab6365da3ac861e1c56520acdf388d421b357c17/net/p5-Net-SNMP/patches/patch-lib_Net_SNMP_Security_USM_pm";
```
