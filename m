From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Mon, 15 Jul 2024 02:29:23 +0000
Message-ID: <326199.rc1677266567@nixpkgs.nixlore.dev>
In-Reply-To: <326199.rc1677255589@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev> <326199.rc1677255589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199#discussion_r1677266567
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

Annoyingly, upstream *doesn't* make sure the paup integration works. If you remove this line, you'll get failed tests because it can't find the paup binary.
