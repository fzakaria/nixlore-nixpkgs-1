From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] magic-wormhole: fix build
Date: Sun, 05 May 2024 13:24:10 +0000
Message-ID: <309258.rc1590313683@nixpkgs.nixlore.dev>
In-Reply-To: <309258.patch.849dc914c00b@nixpkgs.nixlore.dev>
References: <309258@nixpkgs.nixlore.dev> <309258.patch.849dc914c00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309258#discussion_r1590313683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix b/pkgs/development/python-modules/magic-wormhole-mailbox-server/default.nix
> @@ -19,11 +18,12 @@ buildPythonPackage rec {
>    version = "0.4.1";
>    format = "setuptools";
>  
> -  disabled = pythonOlder "3.7";
> +  # python 3.12 support: https://github.com/magic-wormhole/magic-wormhole-mailbox-server/issues/41
> +  disabled = isPy312 || pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
```
