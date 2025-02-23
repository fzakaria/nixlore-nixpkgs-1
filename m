From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: pyopenssl, revert removal of deprecated api
Date: Sun, 23 Feb 2025 12:48:32 +0000
Message-ID: <384452.rc1966771458@nixpkgs.nixlore.dev>
In-Reply-To: <384452.patch.3182bc43ea8d@nixpkgs.nixlore.dev>
References: <384452@nixpkgs.nixlore.dev> <384452.patch.3182bc43ea8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384452#discussion_r1966771458
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -21,7 +21,20 @@
>  }:
>  
>  let
> -  pythonEnv = python.withPackages (
> +  python' = python.override {

```suggestion
  python = python3.override {
```
would be easier
Is there a reason to use `python` as an argument?
