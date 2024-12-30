From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libftdi: fix cross-compile
Date: Mon, 30 Dec 2024 09:38:33 +0000
Message-ID: <369149.rc1899416178@nixpkgs.nixlore.dev>
In-Reply-To: <369149.rc1899235061@nixpkgs.nixlore.dev>
References: <369149@nixpkgs.nixlore.dev> <369149.rc1899235061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369149#discussion_r1899416178
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libftdi/default.nix b/pkgs/development/libraries/libftdi/default.nix
> @@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ libusb-compat-0_1 ];
>  
> +  preConfigure = ''
> +    export PATH="${lib.getDev libusb-compat-0_1}/bin:$PATH"
> +  '';
> +
>    configureFlags = lib.optional (!stdenv.hostPlatform.isDarwin) "--with-async-mode";

IIUC autoconf variables that are computed by some function can be overridden by specifying `ac_cv_<scope>_<variablename>=value` in configureFlags. `<scope>` here happens to be `prog`, but sometimes it's `path`, or `function`, etc... i either just guess until i get it right or grep the autoconf repo ☹️ (e.g. [AC_CHECK_TOOL](https://git.savannah.gnu.org/cgit/autoconf.git/tree/lib/autoconf/programs.m4#n226) is defined to use "prog")
