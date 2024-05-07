From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: run tests again
Date: Tue, 07 May 2024 19:06:08 +0000
Message-ID: <309898.rc1592941570@nixpkgs.nixlore.dev>
In-Reply-To: <309898.rc1592927155@nixpkgs.nixlore.dev>
References: <309898@nixpkgs.nixlore.dev> <309898.rc1592927155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309898#discussion_r1592941570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modemmanager/default.nix b/pkgs/tools/networking/modemmanager/default.nix
> @@ -89,14 +89,18 @@ stdenv.mkDerivation rec {
> [...]
>    doInstallCheck = true;
> -  preInstallCheck = ''
> +  installCheckPhase = ''
> +    runHook preInstallCheck
>      export G_TEST_DBUS_DAEMON="${dbus}/bin/dbus-daemon"
>      patchShebangs tools/tests/test-wrapper.sh
> +    substituteInPlace tools/tests/test-wrapper.sh \
> +      --replace-fail GI_TYPELIB_PATH= GI_TYPELIB_PATH=$GI_TYPELIB_PATH:

Good point, looks like it is not space safe upstream:

https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/blob/218d6d2c5879e97d5f564aff8fa2546212decdfa/tools/tests/test-wrapper.sh.in#L5
