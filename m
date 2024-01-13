From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Sat, 13 Jan 2024 00:24:09 +0000
Message-ID: <273807.rc1451050111@nixpkgs.nixlore.dev>
In-Reply-To: <273807.rc1449587291@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.rc1449587291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1451050111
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

I had a go at removing the upper line as well, as I don't know what it achieves. Inspecting the diff of the build logs suggests that it doesn't have any important effect these days, so I'll remove it. That also removes the needs for fixing any sed compatability issues.
