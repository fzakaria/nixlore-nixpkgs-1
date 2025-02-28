From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-revise: macOS: Skip failing GPG test
Date: Fri, 28 Feb 2025 23:26:20 +0000
Message-ID: <385865.rc1976113847@nixpkgs.nixlore.dev>
In-Reply-To: <385865.patch.b5ab55f25640@nixpkgs.nixlore.dev>
References: <385865@nixpkgs.nixlore.dev> <385865.patch.b5ab55f25640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385865#discussion_r1976113847
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
> @@ -29,12 +30,17 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [

as mentioned above, remember to remove gpg from check inputs on darwin. otherwise lgtm
