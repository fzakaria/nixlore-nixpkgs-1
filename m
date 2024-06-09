From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sun, 09 Jun 2024 23:21:28 +0000
Message-ID: <317900.c2156872456@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2156872456
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, now it gets all the way to building and installing which succeed. I can verify that Julia also downloads the whole of the package registry to the desired folder. However, the actual `julia_19.withPackages` fails due to a SIGKILL:

```
Resolving Julia packages with the following inputs
Julia: /nix/store/jh288dvjm6wwpchv1w424ylhzy6bq4iy-julia-1.9.4
Registry: /nix/store/gxv9wz6knd4a651ydnn98bilk76anl1d-source
/private/tmp/nix-build-julia-package-closure.yml.drv-0/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 124: 52453 Killed: 9               julia -e 'import Pkg
Pkg.Registry.add(Pkg.RegistrySpec(path="/nix/store/gxv9wz6knd4a651ydnn98bilk76anl1d-source"))
...
```

Is that an issue elsewhere or could it mean the codesigning is incorrect now (and so the OS kills it)? Not sure what else to try.
