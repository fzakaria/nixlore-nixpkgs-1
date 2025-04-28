From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns: python3Packages.callPackage -> callPackage, octodns-providers.*: autocall using octodns' python
Date: Mon, 28 Apr 2025 20:09:43 +0000
Message-ID: <402602.rc2064467160@nixpkgs.nixlore.dev>
In-Reply-To: <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
References: <402602@nixpkgs.nixlore.dev> <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402602#discussion_r2064467160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -419,16 +419,15 @@ with pkgs;
> [...]
> -    transip = python3Packages.callPackage ../tools/networking/octodns/providers/transip { };
> +    bind = octodns.python.pkgs.callPackage ../tools/networking/octodns/providers/bind { };
> +    gandi = octodns.python.pkgs.callPackage ../tools/networking/octodns/providers/gandi { };
> +    hetzner = octodns.python.pkgs.callPackage ../tools/networking/octodns/providers/hetzner { };
> +    powerdns = octodns.python.pkgs.callPackage ../tools/networking/octodns/providers/powerdns { };
> +    cloudflare = octodns.python.pkgs.callPackage ../tools/networking/octodns/providers/cloudflare { };
> +    ddns = octodns.python.pkgs.callPackage ../tools/networking/octodns/providers/ddns { };
>    };

You could put this attribute set into the package passthru and only reference it here so you are closer to the required `callPackage` scope.

Additionally, you could use simply implement autocalling instead.

```
    plugins = lib.recurseIntoAttrs (
      lib.packagesFromDirectoryRecursive {
        inherit (python.pkgs) callPackage;
        directory = ./plugins;
      }
    );
