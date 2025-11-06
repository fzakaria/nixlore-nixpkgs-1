From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Thu, 06 Nov 2025 17:35:07 +0000
Message-ID: <414558.rc2500066474@nixpkgs.nixlore.dev>
In-Reply-To: <414558.patch.d538006b4862@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.patch.d538006b4862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2500066474
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6867,6 +6870,20 @@ with pkgs;
>  
>    vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
>  
> +  wild-wrapped =

I think with `mold`, the ideal end goal was to have `mold` (wrapped) and `mold-unwrapped`, but it started as `mold` (unwrapped) so as [an easiest approach `mold-wrapped` was added](https://github.com/NixOS/nixpkgs/pull/257158). So maybe we can start with the right naming. AFAICT if you look for [`wrapped`](https://search.nixos.org/packages?channel=25.05&query=wrapped) most packages are actually done as an `-unwrapped`, but I'm not all that deep into Nixpkgs lore.

Would be good to phase out `mold` to `mold-unwrapped` and then switch the defaults. :/
