From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [python] fix 3.13 support for pylsp and dev tools
Date: Wed, 01 Jan 2025 01:18:23 +0000
Message-ID: <369668.rc1900303830@nixpkgs.nixlore.dev>
In-Reply-To: <369668.patch.09d6a2f64f37@nixpkgs.nixlore.dev>
References: <369668@nixpkgs.nixlore.dev> <369668.patch.09d6a2f64f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369668#discussion_r1900303830
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -38,7 +38,7 @@ buildPythonPackage rec {
>    };
>  
>    meta = with lib; {
> -    changelog = "https://github.com/PyCQA/astroid/blob/${src.rev}/ChangeLog";
> +    changelog = "https://github.com/PyCQA/astroid/blob/v${src.tag}/ChangeLog";

```suggestion
    changelog = "https://github.com/PyCQA/astroid/blob/v${version}/ChangeLog";
```
It's better to not rely on `src` fields as they can be absent when overriding.
