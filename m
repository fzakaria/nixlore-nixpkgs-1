From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sat, 13 Jan 2024 00:21:35 +0000
Message-ID: <273807.rc1451049024@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1449591742@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1449591742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1451049024
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -1,63 +1,141 @@
> [...]
> +  # (check-ldap) the bdb backend got deprecated in favour of mdb in openldap 2.5.0,
> +  #              but the heimdal tests still seem to expect bdb as the openldap backend.
> +  #              This might be fixed upstream in a future update.
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    sed -i '/^DEFAULT_INCLUDES/ s,$, -I..,' cf/Makefile.am.common
> +    sed -i -e 's/date/date --date="@$SOURCE_DATE_EPOCH"/' configure.ac

I played around with dropping this line, and the resulting contents of `include/version.h` mid build looks like this

```c
#ifndef VERSION_HIDDEN
#define VERSION_HIDDEN
#endif
VERSION_HIDDEN const char *const heimdal_long_version = "@(#)$Version: Heimdal 7.99.1 by nixbld on localhost (x86_64-pc-linux-gnu) Tue Jan  1 00:00:00 UTC 1980 $";
VERSION_HIDDEN const char *const heimdal_version = "Heimdal 7.99.1";
```

I think it is safe to remove.
