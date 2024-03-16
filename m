From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer, singularity: add passthru.tests.manualTests.run-image-hello-cowsay
Date: Sat, 16 Mar 2024 16:36:16 +0000
Message-ID: <295810.rc1527198402@nixpkgs.nixlore.dev>
In-Reply-To: <295810.patch.4c98af71516b@nixpkgs.nixlore.dev>
References: <295810@nixpkgs.nixlore.dev> <295810.patch.4c98af71516b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295810#discussion_r1527198402
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -281,6 +282,14 @@ in
>          singularity = finalAttrs.finalPackage;
>        };
>      };
> +    # Run the packages to test. E.g.
> +    # nix run .#apptainer.manualTests.run-image-hello-cowsay
> +    manualTests = {

Oh! I too was wondering about how to better expose "nix run"-able tests: https://github.com/NixOS/nixpkgs/pull/295653#discussion_r1523986413

Wdyt? The idea being that a "test" is a derivation whose successful build indicates a passing test, and a "tester" is a script that needs to be run (by a "test"-derivation or outside the sandbox)
