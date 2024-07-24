From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.commitizen: Add library along with binary
Date: Wed, 24 Jul 2024 16:57:52 +0000
Message-ID: <329638.rc1690149644@nixpkgs.nixlore.dev>
In-Reply-To: <329638.patch.0d808547126d@nixpkgs.nixlore.dev>
References: <329638@nixpkgs.nixlore.dev> <329638.patch.0d808547126d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329638#discussion_r1690149644
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
> @@ -9,7 +9,7 @@
>  , testers
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3.pkgs.buildPythonPackage rec {

Should be

```suggestion
buildPythonPackage rec {
```

for Python library.
You need to import buildPythonPackage and all the Python dependencies.

Because the library needs to compile for python312 and python311.
Actually it doesn't build for python311.
