From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] magic-wormhole: fix build
Date: Sun, 05 May 2024 13:24:40 +0000
Message-ID: <309258.rc1590313791@nixpkgs.nixlore.dev>
In-Reply-To: <309258.patch.262a33eddea4@nixpkgs.nixlore.dev>
References: <309258@nixpkgs.nixlore.dev> <309258.patch.262a33eddea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309258#discussion_r1590313791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix b/pkgs/development/python-modules/magic-wormhole-transit-relay/default.nix
> @@ -4,16 +4,20 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "magic-wormhole-transit-relay";
>    version = "0.2.1";
>    format = "setuptools";
>  
> +  disabled = isPy312 || pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
```
