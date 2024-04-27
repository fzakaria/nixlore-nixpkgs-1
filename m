From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 15:03:34 +0000
Message-ID: <301354.rc1581843988@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.a3d75b1d849e@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.a3d75b1d849e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581843988
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyua/package.nix b/pkgs/by-name/ky/kyua/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      # Fix a linking error on Darwin. Embedding an archive in an archive isn’t portable.
> +      substituteInPlace cli/Makefile.am.inc \
> +        --replace-fail 'libcli_a_LIBADD = libutils.a' "" \
> +        --replace-fail 'CLI_LIBS = ' 'CLI_LIBS = libutils.a '
> +    ''
> +    # These tests fail on Darwin or are unreliable.
> +    + lib.optionalString (finalAttrs.doInstallCheck && stdenv.isDarwin) ''
> +      sed -i utils/process/Makefile.am.inc -e '/executor_pid_test/d'

Another minor nitpick just stumbled over it. Any reason for using both sed and substituteInPlace?
