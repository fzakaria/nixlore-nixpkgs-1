From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: Fix Package Build Failure with CUDA Enabled
Date: Sat, 27 Jul 2024 11:19:47 +0000
Message-ID: <330038.r2203161371@nixpkgs.nixlore.dev>
In-Reply-To: <330038@nixpkgs.nixlore.dev>
References: <330038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330038#pullrequestreview-2203161371
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Result of `nixpkgs-review pr 330038 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "7.0" "8.0" "8.6" ]; cudaEnableForwardCompat = false; allowUnfreePredicate = p: builtins.all ( license: license.free || builtins.elem license.shortName [ "CUDA EULA" "cuDNN EULA" "cuTENSOR EULA" "NVidia OptiX EULA" ] ) (if builtins.isList p.meta.license then p.meta.license else [ p.meta.license ]); permittedInsecurePackages = [ "electron-24.8.6" "zotero-6.0.27" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- koboldcpp

Reviewed-by: 4evy <4evy@users.noreply.github.com>
