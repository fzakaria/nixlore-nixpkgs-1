From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyzstd: 0.16.2 -> 0.17.0
Date: Mon, 12 May 2025 18:24:30 +0000
Message-ID: <406283.rc2085216567@nixpkgs.nixlore.dev>
In-Reply-To: <406283.rc2085203463@nixpkgs.nixlore.dev>
References: <406283@nixpkgs.nixlore.dev> <406283.rc2085203463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406283#discussion_r2085216567
X-GitHub-Login: bartoostveen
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

Good point, I'm not sure either. The build runs fine on 3.13 without `typing-extensions`.
```
# diff -r /nix/store/gr93vh9m3knkv3sbxc2vi3l3pyvl944z-python3.13-pyzstd-0.17.0 /nix/store/3hkj2xdhw4s7wlmkw0pkr58zfz00hndg-python3.13-pyzstd-0.17.0

(cut)

/lib/python3.13/site-packages/pyzstd-0.17.0.dist-info/METADATA
26c26
< Requires-Dist: typing-extensions; python_version < "3.13"
---
> Requires-Dist: typing-extensions>=4.13.2; python_version < "3.13"
```
