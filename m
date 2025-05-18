From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Sun, 18 May 2025 00:48:21 +0000
Message-ID: <369540.rc2094291367@nixpkgs.nixlore.dev>
In-Reply-To: <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.patch.c1baf807e81d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r2094291367
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    ++ lib.optional withSourceAirspyHF airspyhf
> +    ++ lib.optionals withSourceAD9361 [
> +      libad9361
> +      libiio
> +    ]
> +    ++ lib.optional withSourceBladeRF libbladeRF;
> +
> +  cmakeFlags = lib.optional (!withGUI) "-DBUILD_GUI=OFF";

Another nitpick (not a requirement to fix) I managed to miss on my `N` other reviews (sorry):

```suggestion
  cmakeFlags = [ (lib.cmakeBool "BUILD_GUI" withGUI) ];
```

Also, I'm a bit surprised that this isn't automatically detected based on the presence of `glfw`/`zenity`. While this is also **definitely** not required, it would be really cool if you could send a patch their way to add this auto-detection behavior.
