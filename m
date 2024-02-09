From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pycfmodel: 0.21.2 -> 0.22.0, cfripper: 1.15.2 -> 1.15.3
Date: Fri, 09 Feb 2024 10:20:56 +0000
Message-ID: <287419.rc1484126410@nixpkgs.nixlore.dev>
In-Reply-To: <287419.patch.c6e46679703f@nixpkgs.nixlore.dev>
References: <287419@nixpkgs.nixlore.dev> <287419.patch.c6e46679703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287419#discussion_r1484126410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cfripper/default.nix b/pkgs/tools/security/cfripper/default.nix
> @@ -5,15 +5,25 @@
> [...]
> +    repo = "cfripper";
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-SmD3Dq5LicPRe3lWFsq4zqM/yDZ1LsgRwSUA5/RbN9I=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "pluggy~=0.13.1" "pluggy" \

```suggestion
      --replace-fail "pluggy~=0.13.1" "pluggy"
```
Why not `pythonRelaxDepsHook`?
