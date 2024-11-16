From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvtopPackages.apple: darwin support
Date: Sat, 16 Nov 2024 04:32:31 +0000
Message-ID: <356326.rc1844904196@nixpkgs.nixlore.dev>
In-Reply-To: <356326.patch.37cf6e3ee61d@nixpkgs.nixlore.dev>
References: <356326@nixpkgs.nixlore.dev> <356326.patch.37cf6e3ee61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356326#discussion_r1844904196
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -1,18 +1,19 @@
> [...]
>    # these GPU families are partially supported upstream, they are also tricky to build in nixpkgs
>    # volunteers with specific hardware needed to build and test these package variants
>    additionalGPUFamilies = [ "ascend" ];
> -  defaultSupport = builtins.listToAttrs (builtins.map (gpu: { name = gpu; value = true; }) defaultGPUFamilies);
> +
> +  defaultSupport = builtins.listToAttrs (
> +    # apple can only build on darwin, and it can't build everything else, and vice versa
> +    builtins.map (gpu: { name = gpu; value = (gpu == "apple" && stdenv.isDarwin) || (gpu != "apple" && stdenv.isLinux);

use stdenv.hostPlatform.isDarwin or stdenv.hostPlatform.isLinux here
