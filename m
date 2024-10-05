From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: fix libnvrtc patching
Date: Sat, 05 Oct 2024 15:08:24 +0000
Message-ID: <346642.rc1788628049@nixpkgs.nixlore.dev>
In-Reply-To: <346642.rc1788560800@nixpkgs.nixlore.dev>
References: <346642@nixpkgs.nixlore.dev> <346642.rc1788560800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346642#discussion_r1788628049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -175,6 +183,10 @@ buildPythonPackage rec {
>      "extra/"
>    ];
>  
> +  passthru.tests = {
> +    withCuda = tinygrad.override { cudaSupport = true; };

it will be the same as wenn ofborg tries to check an unfree package.
