From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3ql: add `packaging` run-time dependency
Date: Tue, 11 Jun 2024 09:27:46 +0000
Message-ID: <318206.rc1634519415@nixpkgs.nixlore.dev>
In-Reply-To: <318206.patch.63219730067b@nixpkgs.nixlore.dev>
References: <318206@nixpkgs.nixlore.dev> <318206.patch.63219730067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318206#discussion_r1634519415
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
> @@ -20,6 +20,8 @@ python3.pkgs.buildPythonApplication rec {
>  
>    build-system = with python3.pkgs; [ setuptools ];
>  
> +  dependencies = with python3.pkgs; [ packaging ];
> +
>    nativeBuildInputs = [ which ] ++ (with python3.pkgs; [ cython ]);
>  
>    propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3.pkgs; [
    packaging
```
