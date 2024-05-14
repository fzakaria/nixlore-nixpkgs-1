From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Tue, 14 May 2024 13:14:29 +0000
Message-ID: <311156.rc1600023897@nixpkgs.nixlore.dev>
In-Reply-To: <311156.patch.7a4e6733ac27@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.patch.7a4e6733ac27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1600023897
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
> @@ -59,15 +48,15 @@ buildPythonPackage rec {
>      HOME=$(mktemp -d)
>    '';
>  
> -  nativeCheckInputs = [ nose ];
> +  nativeCheckInputs = [ pytest pytest-cov ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
Please use `pytestCheckHook` instead, and we don't need to measure coverage.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
