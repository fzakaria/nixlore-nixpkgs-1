From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cs50: init at 9.4.0
Date: Sun, 25 May 2025 10:11:13 +0000
Message-ID: <410240.c2907736158@nixpkgs.nixlore.dev>
In-Reply-To: <410240@nixpkgs.nixlore.dev>
References: <410240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410240#issuecomment-2907736158
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as requested by @amadejkastelic in https://github.com/NixOS/nixpkgs/issues/410233#issuecomment-2905249885 ,
this works on my system too:

```console
$ nix --version 
nix (Nix) 2.24.12

$ nixos-version 
25.05.20250319.a84ebe2 (Warbler)

```


```console
$ nix-shell -I nixpkgs=. -p "python3.withPackages (p: [p.cs50])"

[nix-shell:...]$ which python
/nix/store/x63rir9pfwc4i8cb51kw7fwq6lfiynvg-python3-3.12.10-env/bin/python

[nix-shell:...]$ python
Python 3.12.10 (main, Apr  8 2025, 11:35:47) [GCC 14.2.1 20250322] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from cs50 import get_int
>>> get_int('enter a num:  ')
enter a num:  qdrwb
enter a num:  !@#4
enter a num:  1234
1234
>>> 

[nix-shell:...]$ [ble: exit]

$ 
```
