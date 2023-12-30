From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Sat, 30 Dec 2023 13:12:52 +0000
Message-ID: <277694.rc1438595506@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1438556559@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1438556559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1438595506
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -19,10 +19,12 @@
>  , useFabricmanager ? false
>  , ibtSupport ? false
>  
> -, prePatch ? ""
> +, prePatch ? "" # why is this "" and not null ?

From what I see `prePatch` and `postPatch` were introduced in 2 different commits by 2 different persons: 7b41780a0e4defe29e2bf9a17511b521db01c67d in 2017 adds `prePatch`, and then @Kiskae in 1e338049757a67c487babb604bc566daa59db52e in 2023 adds `postPatch`. So I suppose it is the same, will change my commit to just change `prePatch`'s default value to null
