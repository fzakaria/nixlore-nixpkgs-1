From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 18:14:56 +0000
Message-ID: <406283.rc2085203463@nixpkgs.nixlore.dev>
In-Reply-To: <406283.patch.269f7b0e85ef@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev> <406283.patch.269f7b0e85ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#discussion_r2085203463
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
> @@ -31,6 +34,10 @@ buildPythonPackage rec {
>  
>    build-system = [
>      setuptools
> +  ] ++ lib.optional (pythonOlder "3.13") typing-extensions;
> +
> +  pythonRelaxDeps = [

Not sure if there's any benefit to this _also_ being optional, matching the `dependencies`?

```suggestion
  pythonRelaxDeps = lib.optionals (pythonOlder "3.13") [
```
