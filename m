From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{ncclient, sshtunnel,docker}: fix missing dependency after paramiko changes
Date: Fri, 27 Sep 2024 05:02:21 +0000
Message-ID: <344429.rc1778010270@nixpkgs.nixlore.dev>
In-Reply-To: <344429.rc1775525271@nixpkgs.nixlore.dev>
References: <344429@nixpkgs.nixlore.dev> <344429.rc1775525271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344429#discussion_r1778010270
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
> @@ -59,7 +62,7 @@ buildPythonPackage rec {
>      mock
>      pytestCheckHook
>      pytest-relaxed
> -  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);

i think his question was only about changing `builtins.attrValues` to `lib.attrValues` as it is just an alias for `builtins`: https://github.com/NixOS/nixpkgs/blob/master/lib/attrsets.nix#L539
