From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Sat, 09 Nov 2024 22:12:06 +0000
Message-ID: <351782.rc1835535991@nixpkgs.nixlore.dev>
In-Reply-To: <351782.rc1835275885@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev> <351782.rc1835275885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#discussion_r1835535991
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/tests.nix b/pkgs/development/python-modules/torch/tests.nix
> @@ -28,4 +28,7 @@ rec {
>      feature = "rocm";
>      libraries = ps: [ ps.torchWithRocm ];
>    };
> +  tester-darwin = callPackage ./mk-darwin-check.nix {
> +    libraries = ps: [ ps.torch ];
> +  };

Can we somehow also add this as part of the tests for the package?
