From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvtopPackages.apple: darwin support
Date: Mon, 18 Nov 2024 06:40:25 +0000
Message-ID: <356326.rc1845962775@nixpkgs.nixlore.dev>
In-Reply-To: <356326.rc1845954692@nixpkgs.nixlore.dev>
References: <356326@nixpkgs.nixlore.dev> <356326.rc1845954692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356326#discussion_r1845962775
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -1,18 +1,35 @@
> [...]
> +  ];
>    # these GPU families are partially supported upstream, they are also tricky to build in nixpkgs
>    # volunteers with specific hardware needed to build and test these package variants
> -  additionalGPUFamilies = [ "apple" "ascend" ];
> -  defaultSupport = builtins.listToAttrs (builtins.map (gpu: { name = gpu; value = true; }) defaultGPUFamilies);
> +  additionalGPUFamilies = [ "ascend" ];
> +  defaultSupport = builtins.listToAttrs (
> +    # apple can only build on darwin, and it can't build everything else, and vice versa

And also I don't like how the ofborg builds are looking after this change. It seems that adding apple to defaultSupport list breaks nvtop-full build. Probably because of the hostPlatform check as well
