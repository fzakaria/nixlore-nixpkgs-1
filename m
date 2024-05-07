From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: run tests again
Date: Tue, 07 May 2024 18:51:53 +0000
Message-ID: <309898.rc1592927155@nixpkgs.nixlore.dev>
In-Reply-To: <309898.patch.f06f290b6644@nixpkgs.nixlore.dev>
References: <309898@nixpkgs.nixlore.dev> <309898.patch.f06f290b6644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309898#discussion_r1592927155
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

Maybe quote this just to be safe. Ideally, we would remove this upstream (example in https://gitlab.gnome.org/GNOME/libsecret/-/merge_requests/141)
