From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Sun, 03 Dec 2023 15:29:21 +0000
Message-ID: <269358.rc1413134499@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1411930004@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1411930004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1413134499
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, rpyc
> +, scipy
> +, callPackage
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "linien-common";
> +  version = "0.8.0";

The issue you showed is fixed in many places in Nixpkgs with:

```nix
preCheck = ''
  export HOME=$(mktemp -d)
'';
```
