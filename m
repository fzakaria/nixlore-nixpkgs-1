From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.requirements-detector: 1.2.2 -> 1.3.2
Date: Fri, 06 Dec 2024 15:13:20 +0000
Message-ID: <362401.rc1873492325@nixpkgs.nixlore.dev>
In-Reply-To: <362401@nixpkgs.nixlore.dev>
References: <362401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362401#discussion_r1873492325
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requirements-detector/default.nix b/pkgs/development/python-modules/requirements-detector/default.nix
> @@ -13,28 +13,30 @@
> [...]
>      semver
> -  ];
> +  ] ++ lib.optionals (pythonOlder "3.11") [ toml ];
>  
> -  nativeCheckInputs = [ pytestCheckHook ];
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    toml

Why's toml still required here?
