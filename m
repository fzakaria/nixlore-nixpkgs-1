From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns: python3Packages.callPackage -> callPackage, octodns-providers.*: autocall using octodns' python
Date: Mon, 28 Apr 2025 20:36:47 +0000
Message-ID: <402602.rc2064558031@nixpkgs.nixlore.dev>
In-Reply-To: <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
References: <402602@nixpkgs.nixlore.dev> <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402602#discussion_r2064558031
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
> @@ -1,26 +1,28 @@
> [...]
> -  natsort,
> -  pytestCheckHook,
> -  python-dateutil,
> -  python,
> -  pythonOlder,
> -  pyyaml,
> +  python3,
> +  python3Packages,

This should be redefined from the overridden python instead.

```
  python3Packages = python.pkgs;
```
