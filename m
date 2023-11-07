From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.10.0 -> 2.10.1; fix #265883
Date: Tue, 07 Nov 2023 21:25:43 +0000
Message-ID: <266016.rc1385605891@nixpkgs.nixlore.dev>
In-Reply-To: <266016.patch.5b6fd0247adb@nixpkgs.nixlore.dev>
References: <266016@nixpkgs.nixlore.dev> <266016.patch.5b6fd0247adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266016#discussion_r1385605891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -31,15 +33,23 @@ in
> [...]
>  
> +  # if we use `copy2` to copy files with permission,
> +  # we will not be able to write to them because of the read-only nix store
> +  # https://github.com/NixOS/nixpkgs/issues/265883
> +  postPatch = ''
> +    substituteInPlace src/pdm/cli/templates/__init__.py \
> +      --replace "shutil.copy2" "shutil.copyfile"
> +  '';

Please check with frostming, whether we can get this upstreamed.
