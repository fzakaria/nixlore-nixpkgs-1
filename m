From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: fix libnvrtc patching
Date: Sat, 05 Oct 2024 11:46:01 +0000
Message-ID: <346642.rc1788565773@nixpkgs.nixlore.dev>
In-Reply-To: <346642.rc1788560800@nixpkgs.nixlore.dev>
References: <346642@nixpkgs.nixlore.dev> <346642.rc1788560800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346642#discussion_r1788565773
X-GitHub-Login: kirillrdy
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

since `allowUnfree` is not default for nixpkgs, is this a usefull change ( this is a question for everyone) ? eg ofborg will not eval this.
