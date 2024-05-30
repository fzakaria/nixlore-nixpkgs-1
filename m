From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 14:37:54 +0000
Message-ID: <315844.rc1620849943@nixpkgs.nixlore.dev>
In-Reply-To: <315844.rc1620564547@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev> <315844.rc1620564547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#discussion_r1620849943
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    substituteInPlace zmkBATx.pro --replace "/usr/lib/x86_64-linux-gnu/dbus-1.0/include" "${dbus.lib}/lib/dbus-1.0/include"
> +    substituteInPlace zmkBATx.pro --replace "PREFIX = /usr/local" "PREFIX = $out"
> +    runHook postPatch
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +    qmake zmkBATx.pro LIBS+="-L$src/thirdparty"

No, I'm just noob, just have done it.
