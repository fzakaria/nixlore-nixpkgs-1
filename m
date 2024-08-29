From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Thu, 29 Aug 2024 02:53:49 +0000
Message-ID: <325630.rc1735502340@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1734347509@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1734347509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1735502340
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  enableMiscellaneous ? true,
> +  enableOpenMP ? false,
> +  enablePython ? true,
> +  extraPythonPackages ? ps: with ps; [ ],
> +  enableRemote ? true,
> +  enableSAR ? true,
> +  enableSegmentation ? true,
> +  enableStereoProcessing ? true,

Actually by default OTB has only core modules and all these options are OFF. They have mentioned in doc that incase one needs some module then one can [turn on](https://www.orfeo-toolbox.org/CookBook/CompilingOTBFromSource.html#native-build-with-system-dependencies), but then that requires compiling again from source. I would prefer to keep these option as this is similar to as mentioned in doc, here I kept all `ON` by default (opposite from OTB) as compiling all takes a bit of time (~30min) incase one doesn't need some some module they can override.

Ideally I would prefer something like this in Nixpkgs so that one don't have to build or compile (possibly can be done later):
- otb (full)
- otbMinimal (only core)
- otbSAR (otbMinimal + SAR related modules)
- otbLearning (otbMinimal + Learning related modules)
- ...
