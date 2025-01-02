From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Thu, 02 Jan 2025 14:43:06 +0000
Message-ID: <351782.rc1900946325@nixpkgs.nixlore.dev>
In-Reply-To: <351782.rc1835275885@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev> <351782.rc1835275885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#discussion_r1900946325
X-GitHub-Login: SomeoneSerge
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

> Can we somehow also add this as part of the tests for the package?

We need to make a derivation which runs this script during the build, and we need to put that derivation under `passthru.tests`
