From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Wed, 25 Dec 2024 18:01:02 +0000
Message-ID: <368017.rc1897440195@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1897054985@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1897054985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1897440195
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    make GODOT="${godot_4}/bin/godot4" install PREFIX=$out
> +
> +    # The Godot binary looks in "../lib" for gdextensions
> +    mkdir -p $out/share/lib
> +    mv $out/share/opengamepadui/*.so $out/share/lib
> +
> +    runHook postInstall
> +  '';

I tried using the default behavior of the install phase, but in this case `make install` requires specifying the install prefix. So in the install phase I'll still need to do:

```bash
make install PREFIX=$out
```

I will move all the other environment variables to `env` that I can, though. Thanks for this review!
