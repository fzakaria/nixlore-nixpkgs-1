From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uv-dynamic-versioning: init at 0.4.0
Date: Fri, 31 Jan 2025 17:23:42 +0000
Message-ID: <378054.rc1937642042@nixpkgs.nixlore.dev>
In-Reply-To: <378054.patch.0d9aa56bafbc@nixpkgs.nixlore.dev>
References: <378054@nixpkgs.nixlore.dev> <378054.patch.0d9aa56bafbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378054#discussion_r1937642042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
> @@ -1,45 +1,49 @@
> [...]
> +    hash = "sha256-JuW/VL8kfzz5mSXRHtrg/hHykgcewaQYfDuO2PALbWc=";
>    };
>  
> -  nativeBuildInputs = [ poetry-core ];
> +  build-system = [ poetry-core ];
>  
> -  propagatedBuildInputs = [ packaging ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
> +  dependencies = [ packaging ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];

```suggestion
  dependencies = [ packaging ];
```
