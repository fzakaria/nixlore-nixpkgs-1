From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns: python3Packages.callPackage -> callPackage, octodns-providers.*: autocall using octodns' python
Date: Mon, 28 Apr 2025 20:35:52 +0000
Message-ID: <402602.rc2064553162@nixpkgs.nixlore.dev>
In-Reply-To: <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
References: <402602@nixpkgs.nixlore.dev> <402602.patch.7e92ae3f3cb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402602#discussion_r2064553162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
> @@ -1,26 +1,28 @@
> [...]
> +in
> +python.pkgs.buildPythonApplication rec {
>    pname = "octodns";
>    version = "1.10.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = python3.pythonOlder "3.8";

```suggestion
  disabled = python.pythonOlder "3.8";
```
