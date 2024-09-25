From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{ncclient, sshtunnel,docker}: fix missing dependency after paramiko changes
Date: Wed, 25 Sep 2024 16:14:13 +0000
Message-ID: <344429.rc1775526944@nixpkgs.nixlore.dev>
In-Reply-To: <344429.rc1775525271@nixpkgs.nixlore.dev>
References: <344429@nixpkgs.nixlore.dev> <344429.rc1775525271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344429#discussion_r1775526944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -59,7 +62,7 @@ buildPythonPackage rec {
>      mock
>      pytestCheckHook
>      pytest-relaxed
> -  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

yeah, I can send that on staging to reduce the rebuild count.
