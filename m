From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Tue, 03 Sep 2024 19:03:42 +0000
Message-ID: <337542.rc1742539083@nixpkgs.nixlore.dev>
In-Reply-To: <337542.rc1742003502@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.rc1742003502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1742539083
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slither-analyzer/package.nix b/pkgs/by-name/sl/slither-analyzer/package.nix
> @@ -1,45 +1,40 @@
> [...]
> -  web3,
>    withSolc ? false,
>    testers,
> -  slither-analyzer,
>  }:
>  
> -buildPythonPackage rec {
> +python3Packages.buildPythonApplication rec {

- slither-analyzer is an app, and I thought it should be moved to the pkgs/by-name.
- and I think had to use `buildPythonApplication`, and I copied some code snippets from some where, see:
  ```
  $ git grep buildPythonApplication pkgs/by-name/
  ```
