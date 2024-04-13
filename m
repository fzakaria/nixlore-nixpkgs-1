From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] imgui: ship vcpkg' (cmake) distribution info
Date: Sat, 13 Apr 2024 06:23:07 +0000
Message-ID: <303682.rc1563751589@nixpkgs.nixlore.dev>
In-Reply-To: <303682.rc1563583910@nixpkgs.nixlore.dev>
References: <303682@nixpkgs.nixlore.dev> <303682.rc1563583910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303682#discussion_r1563751589
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -16,6 +17,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-HMK3sebq/9TuxHQ75+5UIMvN09cPWmq7TFBBwRY4X7o=";
>    };
>  
> +  patches = [

Uh-huh, the intent here actually wasn't to ship these patches to vcpkg' users, but to imgui users. The direct implementation would've been to `applyPatches` in `imgui/default.nix`, but the more scalable solution is to create a fixpoint. I used the `vcpkg` package as one.

I'll revert the vcpkg change
