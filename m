From: "ilaumjd" <ilaumjd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.howdoi: remove broken mark on darwin and remove one bad test case
Date: Thu, 22 Aug 2024 13:23:42 +0000
Message-ID: <335138.rc1727053610@nixpkgs.nixlore.dev>
In-Reply-To: <335138.rc1726722471@nixpkgs.nixlore.dev>
References: <335138@nixpkgs.nixlore.dev> <335138.rc1726722471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335138#discussion_r1727053610
X-GitHub-Login: ilaumjd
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

@SuperSandro2000 i have raised a fix and already merged to the upstream but version not bumped, should we update the reference to the latest commit or keep it to use the tag with this issue?
