From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: 2.5.4 -> 2.5.5
Date: Wed, 08 Jan 2025 18:04:48 +0000
Message-ID: <357983.rc1907591264@nixpkgs.nixlore.dev>
In-Reply-To: <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
References: <357983@nixpkgs.nixlore.dev> <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357983#discussion_r1907591264
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -1,31 +1,52 @@
> [...]
>    };
>  
> +  build-system = with python3Packages; [
> +    setuptools
> +    setuptools-scm
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [ pythonRelaxDepsHook ];

```suggestion
```
This is not longer needed, as it is added automatically when `pythonRelaxDeps` is used
