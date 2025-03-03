From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 18:45:50 +0000
Message-ID: <367695.rc1978008418@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978008418
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
> @@ -0,0 +1,171 @@
> [...]
> +    rev = "07339c738396ebeae57374771ded4dcf11bddf1e";
> +    hash = "sha256-EvEBxlOpQ71BF57VW79WBo/cdxAwTKFXFMiYKyGyyEs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    # Deliberately not using ninja
> +    # because we're jankily composing build outputs from multiple drvs
> +    # ninja won't believe they're up to date

Perhaps `ninja -t restat` will be able to help with this, and speed the builds up some more?
