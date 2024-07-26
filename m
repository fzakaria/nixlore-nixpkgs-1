From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.spark-parser: drop nose dependency
Date: Fri, 26 Jul 2024 16:37:26 +0000
Message-ID: <330001.rc1693332883@nixpkgs.nixlore.dev>
In-Reply-To: <330001.patch.1e95e956596c@nixpkgs.nixlore.dev>
References: <330001@nixpkgs.nixlore.dev> <330001.patch.1e95e956596c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330001#discussion_r1693332883
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spark-parser/default.nix b/pkgs/development/python-modules/spark-parser/default.nix
> @@ -17,9 +17,15 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ click ];
>  
> +  nativeCheckInputs = [ unittestCheckHook ];
> +  unittestFlagsArray = [
> +    "-s"
> +    "test"
> +    "-v"
> +  ];

Does `pytestCheckHook` not work here? We’d generally prefer it when it does.
