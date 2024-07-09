From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.capstone: enable, add distutils patch
Date: Tue, 09 Jul 2024 19:52:26 +0000
Message-ID: <325882.rc1671131778@nixpkgs.nixlore.dev>
In-Reply-To: <325882.rc1671099440@nixpkgs.nixlore.dev>
References: <325882@nixpkgs.nixlore.dev> <325882.rc1671099440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325882#discussion_r1671131778
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
> @@ -4,18 +4,23 @@
> [...]
> -  disabled = pythonAtLeast "3.12";
>  
>    src = capstone.src;
> +  patches = [
> +    # this patch will be included in the 5.0.2 release
> +    (fetchpatch {
> +      name = "drop-distutils-in-python-binding.patch";
> +      url = "https://github.com/capstone-engine/capstone/commit/a67fa1fed374215734174353418b6a466d522726.patch";

Yep. I've update the URL to the rebased version of the patch. Thanks!
