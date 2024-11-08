From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: enable vulkan support
Date: Fri, 08 Nov 2024 18:41:40 +0000
Message-ID: <350091.rc1834893464@nixpkgs.nixlore.dev>
In-Reply-To: <350091.patch.5cd68d33bbcd@nixpkgs.nixlore.dev>
References: <350091@nixpkgs.nixlore.dev> <350091.patch.5cd68d33bbcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350091#discussion_r1834893464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -695,3 +708,6 @@ buildPythonPackage rec {
>      broken = builtins.any trivial.id (builtins.attrValues brokenConditions);
>    };
>  }
> +// lib.optionalAttrs vulkanSupport {
> +  VULKAN_SDK = shaderc.bin;

```suggestion
  env.VULKAN_SDK = shaderc.bin;
```
