From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Thu, 07 Nov 2024 00:32:48 +0000
Message-ID: <351782.rc1831895709@nixpkgs.nixlore.dev>
In-Reply-To: <351782.rc1831821763@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev> <351782.rc1831821763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#discussion_r1831895709
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/mk-torch-compile-check.nix b/pkgs/development/python-modules/torch/mk-torch-compile-check.nix
> @@ -20,19 +20,41 @@ in
> [...]
> +            print("MPS not available because the current MacOS version is not 12.3+ "
> +                  "and/or you do not have an MPS-enabled device on this machine.")
> +
> +        else:
> +            print(
> +              opt_foo2(
> +                torch.randn(10, 10, device="mps"),
> +                torch.randn(10, 10, device="mps")))

I was actually also wondering that is the point of this mk-torch-compile-check.nix to actually do check if the @torch.compile function decorator works? It doesn't work on Darwin because there is no OpenMP supported by default llvm compiler.

Maybe the test for darwin should be in completely separate file.
