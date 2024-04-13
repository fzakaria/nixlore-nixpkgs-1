From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 13 Apr 2024 01:58:22 +0000
Message-ID: <303682.rc1563583910@nixpkgs.nixlore.dev>
In-Reply-To: <303682@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1563583910
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -16,6 +17,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-HMK3sebq/9TuxHQ75+5UIMvN09cPWmq7TFBBwRY4X7o=";
>    };
>  
> +  patches = [

I don't think applying patch to vcpkg ports are a good idea.

First, I'm not even sure this patch will hit mainstream and I want to keep this package as vanilla as possible. 

Second, those patches can be applied by user via [overlay ports](https://learn.microsoft.com/en-us/vcpkg/concepts/overlay-ports). If those patch are needed by one of your project, no need to patch the official package, just add it to your git until maintain accepts the patch.

Unless you have a good argument why we should patch vcpkg ports (and therefore breaking the built-in baseline) I would abstain to diverge from upstream.
