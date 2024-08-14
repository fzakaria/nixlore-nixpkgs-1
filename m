From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm-web: init at 4.0.2
Date: Wed, 14 Aug 2024 12:40:49 +0000
Message-ID: <334559.rc1716853333@nixpkgs.nixlore.dev>
In-Reply-To: <334559.patch.ef03964b9274@nixpkgs.nixlore.dev>
References: <334559@nixpkgs.nixlore.dev> <334559.patch.ef03964b9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334559#discussion_r1716853333
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifm-web/package.nix b/pkgs/by-name/if/ifm-web/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "ifm";
> +  inherit version src;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/php
> +    cp $src $out/php/index.php
> +    cp ${serve_script} $out/bin/ifm
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin $out/php
    cp $src $out/php/index.php
    cp ${serve_script} $out/bin/ifm
    runHook postInstall
  '';
```
