From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Wed, 03 Jan 2024 12:45:20 +0000
Message-ID: <277694.rc1440414104@nixpkgs.nixlore.dev>
In-Reply-To: <277694.rc1438556559@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.rc1438556559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1440414104
X-GitHub-Login: Kiskae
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

I didn't touch it at the time to avoid rebuilds, since it would change all the builds that haven't specified a `prePatch` attribute.
