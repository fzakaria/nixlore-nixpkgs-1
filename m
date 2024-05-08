From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: run tests again
Date: Wed, 08 May 2024 11:24:44 +0000
Message-ID: <309898.rc1593870232@nixpkgs.nixlore.dev>
In-Reply-To: <309898.rc1592927155@nixpkgs.nixlore.dev>
References: <309898@nixpkgs.nixlore.dev> <309898.rc1592927155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309898#discussion_r1593870232
X-GitHub-Login: alyssais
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

Okay, updated to use the now merged upstream patch.
