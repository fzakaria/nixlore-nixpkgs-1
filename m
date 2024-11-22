From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.monai-label: init at 0.8.4
Date: Fri, 22 Nov 2024 17:37:15 +0000
Message-ID: <352534.rc1854364293@nixpkgs.nixlore.dev>
In-Reply-To: <352534.rc1853646629@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev> <352534.rc1853646629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534#discussion_r1854364293
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monai-label/default.nix b/pkgs/development/python-modules/monai-label/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +      ++ d.numpymaxflow
> +      ++ d.openslide
> +      ++ d.pillow
> +      ++ d.psutil
> +      ++ d.scikit-image
> +      ++ d.tensorboard
> +      ++ d.torchvision
> +      ++ d.tqdm

So, this is the exact specification of the declared dependencies. I could refactor it to use a syntax that looks more similar to a usual `dependencies` list, i.e.

```
... ++ with d; lib.flatten [ fire gdown ignite ... tqdm ];
```

but I thought this would be slightly misleading since the reader would initially think those were the Nix packages themselves, so maybe

```
... ++ lib.flatten [ d.fire d.gdown ... ];
```
?
At the moment your suggestion of collecting all MONAI's optional dependencies would work by coincidence, because MONAI has a lot more optdepends and I only taught Nixpkgs about the ones I needed, but if someone in future added more to Nix then we'd pull in unnecessary packages.
