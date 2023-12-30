From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Sat, 30 Dec 2023 10:56:38 +0000
Message-ID: <277694.rc1438556559@nixpkgs.nixlore.dev>
In-Reply-To: <277694.patch.50bfc776d4e8@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev> <277694.patch.50bfc776d4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#discussion_r1438556559
X-GitHub-Login: kirillrdy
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

I am not sure if its useful to commit this. We can look though history and maybe find out why its `""` otherwise just change to `null` and ask original author to review/comment
