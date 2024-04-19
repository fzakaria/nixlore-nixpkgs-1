From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix criteria for removing packages from unstable
Date: Fri, 19 Apr 2024 09:31:09 +0000
Message-ID: <305089.rc1572099557@nixpkgs.nixlore.dev>
In-Reply-To: <305089.patch.fd349f082fb2@nixpkgs.nixlore.dev>
References: <305089@nixpkgs.nixlore.dev> <305089.patch.fd349f082fb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305089#discussion_r1572099557
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -75,11 +75,11 @@ This would allow someone to upgrade between those NixOS releases in a supported
>  
>  ## K3s upkeep for nixpkgs maintainers
>  
> -* A `nixos-stable` release triggers the need of re-setting K3s versions in `nixos-unstable` branch to a single K3s version. After every `nixos-stable` release, K3s maintainers should remove all K3s versions in `nixos-unstable` branch but the latest. While `nixos-stable` keeps the multiple K3s versions necessary for a smooth upgrade to `nixos-unstable`.
> +* After every nixos release, K3s maintainers should remove from `nixos-unstable` all K3s versions that exist in `nixos-stable` but the latest version (which is necessary to avoid coupling system upgrade to k3s upgrade).

suggestion(non-blocking): simpler English:

```suggestion
* After every nixos release, K3s maintainers should remove from `nixos-unstable` all K3s versions that exist in `nixos-stable` except the latest version (to allow decoupling system upgrade from k3s upgrade).
```
