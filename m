From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslogs: 0.14.0 -> 0.15.0
Date: Thu, 23 May 2024 10:53:43 +0000
Message-ID: <313396.rc1611464047@nixpkgs.nixlore.dev>
In-Reply-To: <313396.patch.6360b911311e@nixpkgs.nixlore.dev>
References: <313396@nixpkgs.nixlore.dev> <313396.patch.6360b911311e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313396#discussion_r1611464047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslogs/default.nix b/pkgs/tools/admin/awslogs/default.nix
> @@ -24,19 +24,14 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> 
>    postPatch = ''
> -    substituteInPlace setup.py \
> -      --replace "jmespath>=0.7.1,<1.0.0" "jmespath>=0.7.1" \
> -      --replace '>=3.5.*' '>=3.5'
> +     substituteInPlace setup.py \
> +    --replace "boto3>=1.34.75" "boto3>=1.34.58" \
>    '';

```suggestion
    substituteInPlace setup.py \
      --replace "boto3>=1.34.75" "boto3>=1.34.58" \
  '';
```
