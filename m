From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Wed, 29 Nov 2023 19:24:28 +0000
Message-ID: <268299.rc1409768020@nixpkgs.nixlore.dev>
In-Reply-To: <268299.patch.7cd1467a7737@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.patch.7cd1467a7737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1409768020
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchurl {
> +    url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
> +    hash = "sha256-e9Ty3gMb+nkXGK8sND4ljyrIxP+1fLasiV6DoTiWmsU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    wrapGAppsHook

adding this without further changes does result in a double wrapped application, as its creating a wrapper here already.
We can not use the bashWrapper at all (and can ship ) `__NV_PRIME_RENDER_OFFLOAD` as `--prefix` per `gappsWrapperArgs` or do vice versa and tell  `wrapGAppsHook` not to create the wrapper by setting  `dontWrapGApps = true;` and feeding `gappsWrapperArgs[@]` to the bash wrapper, to i am still unsure to set the variable at all, as there are not really occurences of that in nixpkgs beside for nvidia_offload and gamescope. Maybe someone else with a nvidia card can be a additional source of knowledge here how to handle that (i just have amd cards available).
