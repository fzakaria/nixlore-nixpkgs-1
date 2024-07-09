From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.capstone: enable, add distutils patch
Date: Tue, 09 Jul 2024 19:44:23 +0000
Message-ID: <325882.rc1671099440@nixpkgs.nixlore.dev>
In-Reply-To: <325882.patch.a01707e1a431@nixpkgs.nixlore.dev>
References: <325882@nixpkgs.nixlore.dev> <325882.patch.a01707e1a431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325882#discussion_r1671099440
X-GitHub-Login: risicle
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

This commit isn't in an upstream branch - perhaps it was taken from a PR that got rebase-merged? I'm guessing the commit you want is https://github.com/capstone-engine/capstone/commit/d63211e3acb64fceb8b1c4a0d804b4b027f4ef71
