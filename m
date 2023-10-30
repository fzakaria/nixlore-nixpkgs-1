From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: allow functional declaration within withPackages
Date: Mon, 30 Oct 2023 21:48:15 +0000
Message-ID: <264292.rc1376837121@nixpkgs.nixlore.dev>
In-Reply-To: <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
References: <264292@nixpkgs.nixlore.dev> <264292.patch.fe4c776ae9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264292#discussion_r1376837121
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpycv/default.nix b/pkgs/development/python-modules/bpycv/default.nix
> @@ -52,13 +51,8 @@ buildPythonPackage rec {
> [...]
> -      nativeBuildInputs = [
> -        ((blender-with-packages.override {inherit blender python3Packages;}) {
> -          packages = [ bpycv ];
> -        })
> -      ];
>      } ''
> -      blender-wrapped -b -P ${./bpycv-test.py}
> +      ${blender.withPackages(ps: [ps.bpycv]){}}/bin/blender-wrapped -b -P ${./bpycv-test.py}

```suggestion
      ${blender.withPackages (ps: [ps.bpycv]){}}/bin/blender-wrapped -b -P ${./bpycv-test.py}
```
