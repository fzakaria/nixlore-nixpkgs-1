From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2_pvgrub_image, grub: Refactor, add PVH support
Date: Thu, 27 Mar 2025 03:40:57 +0000
Message-ID: <374753.rc2015551390@nixpkgs.nixlore.dev>
In-Reply-To: <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
References: <374753@nixpkgs.nixlore.dev> <374753.patch.47881f96c7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374753#discussion_r2015551390
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3550,6 +3550,14 @@ with pkgs;
>      xenSupport = true;
>    };
>  
> +  grub2_xen_pvh = grub2.override {
> +    xenPvhSupport = true;
> +  };
> +
> +  grub2_pvgrub_image = (callPackage ../by-name/gr/grub2_pvhgrub_image/package.nix { }).override {

```suggestion
  grub2_pvgrub_image = grub2_pvhgrub_image.override {
```
