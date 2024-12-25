From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Wed, 25 Dec 2024 02:36:00 +0000
Message-ID: <368017.rc1897054985@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1897054985
X-GitHub-Login: pluiedev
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

I think if you set `env.GODOT = lib.getExe godot_4;` and just use the default behavior of make's install phase, then most of this won't be necessary

```suggestion
  env = {
    GODOT = lib.getExe godot_4;
    EXPORT_TEMPLATE = "${godot_4-export-templates}";
    BUILD_TYPE = if withDebug then "debug" else "release";
  };
  
  postInstall = ''
    # The Godot binary looks in "../lib" for gdextensions
    mkdir -p $out/share/lib
    mv $out/share/opengamepadui/*.so $out/share/lib
  '';
```
