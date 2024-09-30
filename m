From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{ncclient, sshtunnel,docker}: fix missing dependency after paramiko changes
Date: Mon, 30 Sep 2024 11:56:35 +0000
Message-ID: <344429.rc1780979507@nixpkgs.nixlore.dev>
In-Reply-To: <344429.patch.7ab47b15138c@nixpkgs.nixlore.dev>
References: <344429@nixpkgs.nixlore.dev> <344429.patch.7ab47b15138c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344429#discussion_r1780979507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docker/default.nix b/pkgs/development/python-modules/docker/default.nix
> @@ -58,10 +57,7 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> -    paramiko
> -    pynacl
> -    websocket-client
> -  ];
> +  ] ++ lib.flatten (lib.attrValues optional-dependencies);

see https://github.com/docker/docker-py/blob/7.1.0/.github/workflows/ci.yml#L50 and we want to follow upstream here
