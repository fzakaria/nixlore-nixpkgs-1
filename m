From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: macOS: Skip failing GPG test
Date: Fri, 28 Feb 2025 19:17:32 +0000
Message-ID: <385865.rc1975905407@nixpkgs.nixlore.dev>
In-Reply-To: <385865.patch.b5ab55f25640@nixpkgs.nixlore.dev>
References: <385865@nixpkgs.nixlore.dev> <385865.patch.b5ab55f25640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385865#discussion_r1975905407
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
> @@ -29,6 +30,11 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals stdenv.isDarwin [

Should be
```suggestion
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
```
these days. (And I guess the dependency should be conditional too.)
