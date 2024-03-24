From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer, singularity: add passthru.tests.manualTests.run-image-hello-cowsay
Date: Sun, 24 Mar 2024 19:48:37 +0000
Message-ID: <295810.rc1536899610@nixpkgs.nixlore.dev>
In-Reply-To: <295810.rc1527198402@nixpkgs.nixlore.dev>
References: <295810@nixpkgs.nixlore.dev> <295810.rc1527198402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295810#discussion_r1536899610
X-GitHub-Login: ShamrockLee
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

@SomeoneSerge It might require some consensus to define a place for these manual tests. We could open another issue or document-changing PR to about that.

At least we expect that those test script packages be successfully built. Maybe we could put them inside `tests.manualTests` with `recurseIntoAttrs` to make the CI build them automatically.
