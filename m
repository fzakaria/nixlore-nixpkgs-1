From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Tue, 14 May 2024 01:08:48 +0000
Message-ID: <311198.rc1599257522@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1598689037@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1598689037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1599257522
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -23,7 +23,15 @@ buildPythonPackage rec {
>  
>    buildInputs = [ pkgs.db ];
>  
> -  doCheck = pythonOlder "3.12"; # distutils usage
> +  broken = pythonOlder "3.6";

Maybe yeah, I checked again and it is recommended to replace the dependency if possible for Python 3.6+ : 
![image](https://github.com/NixOS/nixpkgs/assets/14914796/2a574c5d-708f-4c7a-b47e-70cffb4f2436)

In the case, where we want to maximize compatibility, it's most likely a good idea to keep it until Python 3.10.

![image](https://github.com/NixOS/nixpkgs/assets/14914796/ad9e470f-0751-4637-a7a1-a50506a29497)

So you're right, I will update this.
