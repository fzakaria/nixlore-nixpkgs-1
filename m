From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Fri, 31 May 2024 11:17:04 +0000
Message-ID: <316110.rc1622272529@nixpkgs.nixlore.dev>
In-Reply-To: <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev> <316110.patch.c649478ee981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#discussion_r1622272529
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoolman/frontend.nix b/pkgs/by-name/sp/spoolman/frontend.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  inherit (common) version;
> +
> +  src = "${common.src}/client";
> +
> +  npmDepsHash = "sha256-+DDG0/T31xNcuBQprwmgjtGWsdxGkxFln0dekL0HT2Q=";
> +
> +  meta = common.meta // {

```suggestion
  installPhase = ''
    mkdir -p $out
    cp -r dist/* $out/
  '';
```
