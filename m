From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:33:10 +0000
Message-ID: <336899.rc1729666914@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.132c35336227@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.132c35336227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729666914
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyverilog/default.nix b/pkgs/development/python-modules/pyverilog/default.nix
> @@ -24,18 +25,20 @@ buildPythonPackage rec {
>    patchPhase = ''
>      # The path to Icarus can still be overridden via an environment variable at runtime.
>      substituteInPlace pyverilog/vparser/preprocessor.py \
> -      --replace "iverilog = 'iverilog'" "iverilog = '${iverilog}/bin/iverilog'"
> +      --replace-fail "iverilog = 'iverilog'" "iverilog = '${iverilog}/bin/iverilog'"

```suggestion
      --replace-fail "iverilog = 'iverilog'" "iverilog = '${lib.getExe' iverilog "iverilog"}'"
```
