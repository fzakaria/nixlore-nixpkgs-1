From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ploomber-extension: disable tests that fail on Darwin
Date: Thu, 15 May 2025 03:21:59 +0000
Message-ID: <407133.rc2090154500@nixpkgs.nixlore.dev>
In-Reply-To: <407133.patch.43a0e341d08a@nixpkgs.nixlore.dev>
References: <407133@nixpkgs.nixlore.dev> <407133.patch.43a0e341d08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407133#discussion_r2090154500
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ploomber-extension/default.nix b/pkgs/development/python-modules/ploomber-extension/default.nix
> @@ -40,6 +40,15 @@ buildPythonPackage rec {
>      pytest-jupyter
>    ];
>  
> +  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [

Shouldn't this technically be `buildPlatform` given the circumstances under which these tests fail?
