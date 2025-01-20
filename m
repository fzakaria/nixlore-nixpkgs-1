From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedistar: init at 1.11.0
Date: Mon, 20 Jan 2025 23:45:18 +0000
Message-ID: <366043.rc1922915336@nixpkgs.nixlore.dev>
In-Reply-To: <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
References: <366043@nixpkgs.nixlore.dev> <366043.patch.7d568727cf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366043#discussion_r1922915336
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fedistar/package.nix b/pkgs/by-name/fe/fedistar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      cp -r out/* $out/
> +      runHook postInstall
> +    '';
> +  });
> +
> +in
> +rustPlatform.buildRustPackage {
> +  inherit version pname src;

Add `frontend-build` for the update script
Nit: split long inherits into multiple lines, pname before version
```suggestion
  inherit
    pname
    version
    src
    frontend-build
    ;
```
