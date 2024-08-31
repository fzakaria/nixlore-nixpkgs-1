From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.howdoi: remove broken mark on darwin and remove one bad test case
Date: Sat, 31 Aug 2024 13:20:55 +0000
Message-ID: <335138.rc1739715512@nixpkgs.nixlore.dev>
In-Reply-To: <335138.rc1726722471@nixpkgs.nixlore.dev>
References: <335138@nixpkgs.nixlore.dev> <335138.rc1726722471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335138#discussion_r1739715512
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/howdoi/default.nix b/pkgs/development/python-modules/howdoi/default.nix
> @@ -50,12 +50,14 @@ buildPythonPackage rec {
>      export HOME=$(mktemp -d)
>    '';
>  
> -  disabledTests = [ "test_colorize" ];
> +  disabledTests = [
> +    "test_colorize"
> +    "test_missing_pre_or_code_query"
> +  ];

Use `patches` to apply the commit to the current version.
