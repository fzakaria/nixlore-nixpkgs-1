From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flaxlib: fix build
Date: Sun, 19 Jan 2025 10:32:04 +0000
Message-ID: <373159.rc1921522023@nixpkgs.nixlore.dev>
In-Reply-To: <373159.patch.fb4974c5ed69@nixpkgs.nixlore.dev>
References: <373159@nixpkgs.nixlore.dev> <373159.patch.fb4974c5ed69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373159#discussion_r1921522023
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
> @@ -49,6 +49,13 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  env = {
> +    # https://github.com/google/flax/issues/4491
> +    # Upstream should update Cargo.lock
> +    # For us, enable PYO3_USE_ABI3_FORWARD_COMPATIBILITY only use python stable API. If it pass compile, there will be no problem.

```suggestion
    # Enabling `PYO3_USE_ABI3_FORWARD_COMPATIBILITY` allows us to temporarily avoid the issue
```
Suggestion
