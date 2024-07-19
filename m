From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: move __attrsFailEvaluation to allow deeper inspection
Date: Fri, 19 Jul 2024 08:24:47 +0000
Message-ID: <324685.rc1684033317@nixpkgs.nixlore.dev>
In-Reply-To: <324685.patch.45a663d8eca2@nixpkgs.nixlore.dev>
References: <324685@nixpkgs.nixlore.dev> <324685.patch.45a663d8eca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324685#discussion_r1684033317
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -50,10 +49,14 @@ let
> [...]
>      # Maintain a reference to the final cudaPackages.
> -    # Without this, if we use `final.callPackage` and a package accepts `cudaPackages` as an argument,
> -    # it's provided with `cudaPackages` from the top-level scope, which is not what we want. We want to
> -    # provide the `cudaPackages` from the final scope -- that is, the *current* scope.
> -    cudaPackages = final;
> +    # Without this, if we use `final.callPackage` and a package accepts `cudaPackages` as an
> +    # argument, it's provided with `cudaPackages` from the top-level scope, which is not what we
> +    # want. We want to provide the `cudaPackages` from the final scope -- that is, the *current*

The change is fine within the scope of the PR, but the comment is misleading because packages under `cudaPackages` should not ask for the entire scope as an argment, they should ask for individual components CC @ConnorBaker
