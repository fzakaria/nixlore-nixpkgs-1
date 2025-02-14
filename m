From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.1.7 -> 8.1.8
Date: Fri, 14 Feb 2025 12:57:06 +0000
Message-ID: <381664.rc1956109457@nixpkgs.nixlore.dev>
In-Reply-To: <381664.patch.fc223e48a00c@nixpkgs.nixlore.dev>
References: <381664@nixpkgs.nixlore.dev> <381664.patch.fc223e48a00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381664#discussion_r1956109457
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -12,23 +12,24 @@
> [...]
>      repo = "click";
>      tag = version;
> -    hash = "sha256-8YqIKRyw5MegnRwAO7YTCZateEFQFTH2PHpE8gTPTow=";
> +    hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
>    };
>  
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
> +  propagatedBuildInputs = [ flit-core ] ++ (lib.optionals (pythonOlder "3.8") [ importlib-metadata ]);

```suggestion
  build-system = [ flit-core ];
  dependencies = lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
```
