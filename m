From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 16:10:29 +0000
Message-ID: <261315.rc1360914393@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.0eff748a72c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1360914393
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12440,17 +12444,73 @@ with pkgs;
> [...]
> +    rocmSupport = false;
> +    ucx = ucx-cuda;
> +    ucc = ucc-cuda;
> +  };
>  
> -  outils = callPackage ../tools/misc/outils { };
> +  # We need to use the 5.0.x branch until it is released
> +  openmpi-rocm = (openmpi.overrideAttrs (final: prev: {

This is a very brittle construction, which most likely breaks when openmpi is updated next (either one, 4 or 5). Having such a lengthy override in all-packages make this big file even worse. 
You could make a separate file for openmpi-5. However, I would rather prefer to wait until openmpi-5 is released (it hopefully does not take that long anymore). That is usually how I personally handle it for my packages and developments.

Is there any reason that speaks against having openmpi-5 with rocm support out-of-tree until it is stable?

EDIT: I did overlook that in the draft PR.
