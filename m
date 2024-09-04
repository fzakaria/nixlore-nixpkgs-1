From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Wed, 04 Sep 2024 16:05:32 +0000
Message-ID: <326199.rc1744064955@nixpkgs.nixlore.dev>
In-Reply-To: <326199.rc1677255589@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev> <326199.rc1677255589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199#discussion_r1744064955
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
> @@ -1,45 +1,47 @@
> [...]
> -    "test_findall_multiple"
> -  ];
> +  nativeCheckInputs = [ pytestCheckHook ];
>  
>    pythonImportsCheck = [ "dendropy" ];
>  
> -  meta = with lib; {
> +  env.DENDROPY_PAUP_EXECUTABLE_PATH = if paupIntegration then lib.getExe paup else "NONE";

Okay, then I will make it a separate PR.
