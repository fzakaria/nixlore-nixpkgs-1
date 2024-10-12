From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib: add exception to build olm on hydra
Date: Sat, 12 Oct 2024 14:27:19 +0000
Message-ID: <347899.rc1797710610@nixpkgs.nixlore.dev>
In-Reply-To: <347899.rc1797708875@nixpkgs.nixlore.dev>
References: <347899@nixpkgs.nixlore.dev> <347899.rc1797708875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347899#discussion_r1797710610
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
> @@ -12,6 +12,11 @@
>    nixpkgsArgs ? { config = {
>      allowUnfree = false;
>      inHydra = true;
> +    # Exceptional unsafe packages that we still build and distribute,
> +    # so users choosing to allow don't have to rebuild them every time.
> +    permittedInsecurePackages = [
> +      "olm-3.2.16" # see PR #347899
> +    ];

Ok, dropped.
