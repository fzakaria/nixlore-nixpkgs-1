From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Wed, 23 Apr 2025 16:04:10 +0000
Message-ID: <401003.rc2056396867@nixpkgs.nixlore.dev>
In-Reply-To: <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2056396867
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildPhase = ''
> +    make -C src
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp src/snander $out/bin/
> +  '';

I think this might be cleaner and also install the udev rules, which can then be included on NixOS via `config.services.udev.packages`:

```suggestion
  makeFlags = [ "-C" "src" ];
  installFlags = [
    "DESTDIR=${placeholder "out"}"
    "PREFIX="
  ];
```
