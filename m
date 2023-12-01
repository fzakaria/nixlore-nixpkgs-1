From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdbscan: Fix build
Date: Fri, 01 Dec 2023 07:29:08 +0000
Message-ID: <269435.rc1411717276@nixpkgs.nixlore.dev>
In-Reply-To: <269435.patch.5f008a9e825c@nixpkgs.nixlore.dev>
References: <269435@nixpkgs.nixlore.dev> <269435.patch.5f008a9e825c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269435#discussion_r1411717276
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -2,40 +2,30 @@
> [...]
> -    })
> -  ];
>  
>    pythonRemoveDeps = [ "cython" ];
> -  nativeBuildInputs = [ pythonRelaxDepsHook cython ];
> -  propagatedBuildInputs = [ numpy scipy scikit-learn joblib six ];
> +  nativeBuildInputs = [ pythonRelaxDepsHook cython setuptools ];
> +  propagatedBuildInputs = [ oldest-supported-numpy scipy scikit-learn joblib six ];

```suggestion
  nativeBuildInputs = [ pythonRelaxDepsHook cython setuptools oldest-supported-numpy ];
  propagatedBuildInputs = [ numpy scipy scikit-learn joblib six ];
```

missed this. oldest-supported-numpy is a build input (i think it just resolves to numpy).
