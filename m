From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nrfutil: reinit at 7.11.1
Date: Tue, 06 Aug 2024 14:17:40 +0000
Message-ID: <327945.rc1705625191@nixpkgs.nixlore.dev>
In-Reply-To: <327945.rc1703431127@nixpkgs.nixlore.dev>
References: <327945@nixpkgs.nixlore.dev> <327945.rc1703431127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327945#discussion_r1705625191
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -68,6 +68,8 @@
>  
>  - `nginx` package no longer includes `gd` and `geoip` dependencies. For enabling it, override `nginx` package with the optionals `withImageFilter` and `withGeoIP`.
>  
> +- `nrfutil` which previously pointed to the now-deprecated `pc-nrfutil` python package, has been repackaged under the same name with the new nrfutil tool.

It's possible for the binary to have a different name than the package, but I'll defer to your judgement on this.

My point wasn't that the dash was literally part of the name, just that replacing space with a dash is common. `nrfUtil` or `nrf_util` could also work.

The idea being that old consumers can get a `nrfutil (pc-nrfutil) is deprecated please use nrf-util instead` build time error

If the program is user facing and never used in scripts and such it's probably not a big deal
