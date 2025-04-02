From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Wed, 02 Apr 2025 13:33:56 +0000
Message-ID: <393885.rc2024842806@nixpkgs.nixlore.dev>
In-Reply-To: <393885.patch.221a0abd6c4a@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev> <393885.patch.221a0abd6c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#discussion_r2024842806
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-pfn-extras/default.nix b/pkgs/development/python-modules/pytorch-pfn-extras/default.nix
> @@ -116,5 +116,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/pfnet/pytorch-pfn-extras/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ samuela ];
> +    # test_profile_report is broken on darwin
> +    broken = stdenv.hostPlatform.isDarwin;

Why not using `badPlatforms` here too?
