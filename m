From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mopidy: test & cleanup
Date: Fri, 15 Nov 2024 16:32:46 +0000
Message-ID: <356021.rc1844144596@nixpkgs.nixlore.dev>
In-Reply-To: <356021.patch.9262fc48f95d@nixpkgs.nixlore.dev>
References: <356021@nixpkgs.nixlore.dev> <356021.patch.9262fc48f95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356021#discussion_r1844144596
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -1,23 +1,19 @@
> [...]
> +    name = "mopidy-with-extensions-${cfg.package.version}";
> +    paths = lib.closePropagation cfg.extensionPackages;
> +    pathsToLink = [ "/${pkgs.mopidyPackages.python.sitePackages}" ];
> +    nativeBuildInputs = [ pkgs.makeWrapper ];
>      postBuild = ''
> -      makeWrapper ${mopidy}/bin/mopidy $out/bin/mopidy \
> -        --prefix PYTHONPATH : $out/${mopidyPackages.python.sitePackages}
> +      makeWrapper ${cfg.package}/bin/mopidy $out/bin/mopidy \

Can `lib.getExe` be used here?

```suggestion
      makeWrapper ${lib.getExe cfg.package} $out/bin/mopidy \
```
