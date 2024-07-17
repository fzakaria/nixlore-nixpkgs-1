From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wxpython: fix build
Date: Wed, 17 Jul 2024 17:36:42 +0000
Message-ID: <326142.rc1681446492@nixpkgs.nixlore.dev>
In-Reply-To: <326142.patch.441304966497@nixpkgs.nixlore.dev>
References: <326142@nixpkgs.nixlore.dev> <326142.patch.441304966497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326142#discussion_r1681446492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
> @@ -61,6 +67,15 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  postPatch = lib.optionalString (pythonAtLeast "3.12") ''

```suggestion
  postPatch = ''
```
Please do this unconditional so that we spot issues easier
