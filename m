From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Sun, 27 Oct 2024 11:19:11 +0000
Message-ID: <343246.rc1818065630@nixpkgs.nixlore.dev>
In-Reply-To: <343246.patch.4c4b30e9556d@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.patch.4c4b30e9556d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1818065630
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -1,39 +1,43 @@
> [...]
> +  version = "0.44.1";
>  
> -  inherit (torch) cudaCapabilities cudaPackages cudaSupport;
> -  inherit (cudaPackages) backendStdenv cudaVersion;
> +  inherit (torch) cudaPackages cudaSupport;
> +  inherit (cudaPackages) cudaVersion;
> +
> +  cudaVersionString = lib.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor cudaVersion);

This will do for an interim solution but we'll be relying on upstream not changing the naming scheme. For now let's just add a `NOTE:` warning maybe, that when it breaks it's easier to find out what needs to be done
