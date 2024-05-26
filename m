From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pikepdf: 8.14.0 -> 8.15.1
Date: Sun, 26 May 2024 05:12:57 +0000
Message-ID: <308625.rc1615024646@nixpkgs.nixlore.dev>
In-Reply-To: <308625.patch.ce0985a4b31f@nixpkgs.nixlore.dev>
References: <308625@nixpkgs.nixlore.dev> <308625.patch.ce0985a4b31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308625#discussion_r1615024646
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -81,6 +82,10 @@ buildPythonPackage rec {
>      pillow
>    ];
> 
> +  # lxml<5,>=4.8 not satisfied by version 5.1.0
> +  # remove when python3.9 is removed
> +  pythonRelaxDeps = lib.optional (pythonOlder "3.10") "lxml";

```suggestion
  pythonRelaxDeps = if (pythonOlder "3.10") then [ "lxml" ] else null;
```
We don't have to give up on avoiding mass rebuilds.
