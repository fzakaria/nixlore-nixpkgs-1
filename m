From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: init at 0.9.15
Date: Thu, 19 Dec 2024 23:48:14 +0000
Message-ID: <365059.rc1893270817@nixpkgs.nixlore.dev>
In-Reply-To: <365059.rc1887715538@nixpkgs.nixlore.dev>
References: <365059@nixpkgs.nixlore.dev> <365059.rc1887715538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365059#discussion_r1893270817
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      "Utility"
> +    ];
> +  };
> +
> +  postInstall = ''
> +    mv $out/bin/lockbook-linux $out/bin/lockbook-desktop
> +    install -D public_site/favicon.svg $out/share/icons/hicolor/scalable/apps/lockbook.svg
> +    patchelf --add-rpath "${lib.makeLibraryPath buildInputs}" $out/bin/lockbook-desktop

Could you direct me to an example that uses `makeWrapper` to accomplish this? I found many examples that use `patchelf` the way I'm trying to do here, but struggling to form a grep that reveals the way to modify rpath using `makeWrapper`.

I did however, based on the examples I found, moved `patchelf` to `postFixup` which seems more idiomatic. Lmk if you think this is good enough.
