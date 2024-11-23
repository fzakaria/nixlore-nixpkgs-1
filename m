From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Sat, 23 Nov 2024 17:29:28 +0000
Message-ID: <320396.rc1855231441@nixpkgs.nixlore.dev>
In-Reply-To: <320396.rc1853639995@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev> <320396.rc1853639995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#discussion_r1855231441
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --replace-fail '$(shell git log -1 --format=%cd --date=format:%G-%m-%d-%H-%M)' 1980-01-01-00-00
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make linux
> +    runHook postBuild
> +  '';

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/j6h6qr5n33avwx6mjfrz5c732165ikdz-autobindings
source root is autobindings
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage ./constants
Building subPackage ./experiments/server_hosting
Building subPackage ./features
Building subPackage ./generate
Building subPackage ./templates
templates/lib_template.go:36:2: missing import path
```

ETA: I went and looked at the implementation of `buildGoModule` and it doesn't seem to reference `makeFlags` at all...
