From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyopenssl: 24.3.0 -> 25.0.0
Date: Sun, 23 Feb 2025 03:20:36 +0000
Message-ID: <383868.rc1966659131@nixpkgs.nixlore.dev>
In-Reply-To: <383868.patch.986e8a7c6f9d@nixpkgs.nixlore.dev>
References: <383868@nixpkgs.nixlore.dev> <383868.patch.986e8a7c6f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383868#discussion_r1966659131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
> @@ -39,6 +46,8 @@ buildPythonPackage rec {
>      sphinx-rtd-theme
>    ];
>  
> +  propagatedBuildInputs = [ typing-extensions ];

```suggestion
  dependencies = [ typing-extensions ];
```
and make this conditional to `pythonOlder "3.13"`
