From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 11:43:28 +0000
Message-ID: <315844.rc1620549863@nixpkgs.nixlore.dev>
In-Reply-To: <315844.patch.09f960efb710@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev> <315844.patch.09f960efb710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#discussion_r1620549863
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmkBATx/package.nix b/pkgs/by-name/zm/zmkBATx/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    qt6.qtconnectivity
> +    dbus.lib
> +    simpleBluez
> +  ];
> +
> +  patchPhase = ''
> +    runHook prePatch
> +    substituteInPlace zmkBATx.pro --replace "/usr/include/dbus-1.0" "${dbus.dev}/include/dbus-1.0"

Use `--replace-fail` by default everywhere
