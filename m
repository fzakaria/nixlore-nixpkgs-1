From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Thu, 26 Oct 2023 08:02:49 +0000
Message-ID: <263048.rc1372753054@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.956abdcaeefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1372753054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
> @@ -18,8 +19,7 @@ buildPythonPackage rec {
>    pname = "mayavi";
>    version = "4.8.1";
>    format = "setuptools";
> -
> -  disabled = pythonOlder "3.8";
> +  disabled = (pythonOlder "3.8" || pythonAtLeast "3.11");

```suggestion
  disabled = pythonOlder "3.8" || pythonAtLeast "3.11";
```
