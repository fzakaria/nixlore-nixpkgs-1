From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Thu, 30 Nov 2023 18:18:53 +0000
Message-ID: <268299.rc1411098321@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1409768020@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1409768020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1411098321
X-GitHub-Login: jankaifer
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

Thanks for these tips. I just used `gappsWrapperArgs` as you suggested because that seems like the best solution.

I think it's fine to include the env var because it's nvidia-specific option anyway and it will make it easier for a bunch of users. I also include it only as a default so it's easy to override.
