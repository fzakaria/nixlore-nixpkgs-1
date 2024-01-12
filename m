From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Fri, 12 Jan 2024 00:37:50 +0000
Message-ID: <273807.rc1449591742@nixpkgs.nixlore.dev>
In-Reply-To: <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev> <273807.patch.fe2a639aa74b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#discussion_r1449591742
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

I think this line should get investigated. It seems to have been added in https://github.com/NixOS/nixpkgs/commit/cb1e30f84bc1814c693a2e224022a5b528192cae, but upstream seems to have implemented support for reproducible builds a year earlier (https://github.com/heimdal/heimdal/pull/336, https://github.com/heimdal/heimdal/commit/6d27e0048963955b547584f004109bbbad6e9baf, https://github.com/heimdal/heimdal/commit/469366ddb8b38c57c1b443002612078d2760b946). Maybe this line can be dropped?
