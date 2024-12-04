From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knock: init at 0.8
Date: Wed, 04 Dec 2024 10:15:12 +0000
Message-ID: <356740.rc1869137440@nixpkgs.nixlore.dev>
In-Reply-To: <356740.rc1868847016@nixpkgs.nixlore.dev>
References: <356740@nixpkgs.nixlore.dev> <356740.rc1868847016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356740#discussion_r1869137440
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace Makefile.am \
> +      --replace-fail "sbin_PROGRAMS = knockd" "bin_PROGRAMS += knockd" \
> +      --replace-fail "dist_sbin_SCRIPTS = src/knock_helper_ipt.sh" "" \
> +      --replace-fail "sysconf_DATA = knockd.conf" "" \
> +      --replace-fail "dist_doc_DATA = README.md TODO ChangeLog COPYING" "" \
> +      --replace-fail "src/knock_helper_ipt.sh" ""

I was thinking about just patching the `sbin_PROGAMS` part ^^', in this case this should indeed be a patch.
