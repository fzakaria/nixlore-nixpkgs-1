From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages.hacking: 6.1.0 -> 7.0.0
Date: Sun, 25 Aug 2024 21:34:28 +0000
Message-ID: <337223.rc1730434534@nixpkgs.nixlore.dev>
In-Reply-To: <337223.patch.234e59830181@nixpkgs.nixlore.dev>
References: <337223@nixpkgs.nixlore.dev> <337223.patch.234e59830181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337223#discussion_r1730434534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
> @@ -7,29 +7,32 @@
> [...]
>  
>    postPatch = ''
>      sed -i 's/flake8.*/flake8/' requirements.txt
> -    substituteInPlace hacking/checks/python23.py \
> -      --replace 'H236: class Foo(object):\n    __metaclass__ = \' 'Okay: class Foo(object):\n    __metaclass__ = \'
> -    substituteInPlace hacking/checks/except_checks.py \
> -      --replace 'H201: except:' 'Okay: except:'
>    '';

We can probably drop postPatch now entirely.
