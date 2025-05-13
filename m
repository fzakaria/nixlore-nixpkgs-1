From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: fix compiler selection
Date: Tue, 13 May 2025 08:49:14 +0000
Message-ID: <402198.rc2086281167@nixpkgs.nixlore.dev>
In-Reply-To: <402198.patch.e9b2edb49163@nixpkgs.nixlore.dev>
References: <402198@nixpkgs.nixlore.dev> <402198.patch.e9b2edb49163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402198#discussion_r2086281167
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildPackages,
> +  extraMakeFlags ? [ ],
> +}:
> +# Absolute paths for compilers avoid any PATH-clobbering issues.
> +[
> +  "CC=${
> +    if stdenv.cc.isClang then
> +      lib.getExe' stdenv.cc.cc "clang"

I was about to ask what this is about then I found https://github.com/NixOS/nixpkgs/pull/390631/commits/fbc5923fb30c7e1957a729f19f22968083fb473f.

Can you add the reasoning as comment here, please? Because without the necessary context the condition here looks pretty weird :D
