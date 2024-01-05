From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Fri, 05 Jan 2024 09:16:42 +0000
Message-ID: <277694.rc1442650853@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1440427040@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1440427040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1442650853
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -19,10 +19,12 @@
> [...]
>  , ibtSupport ? false
>  
> -, prePatch ? ""
> +, prePatch ? null
>  , postPatch ? null
>  , patchFlags ? null
>  , patches ? [ ]
> +, preInstall ? null

Ok, looks like I didn't actually tested it even though I thought I did ... Anyway indeed this was missing, now that I fixed it I indeed no longer see any `lib/tls` directory in the nvidia-x11 package, as it should. However I couldn't test if it properly works because for some reason with that testing profile X puts the nvidia-x11 modules after the regular xorg modules, which causes the xorg GLX module to be loaded instead of the nvidia one and thus makes nvidia fails. But it should work ?
