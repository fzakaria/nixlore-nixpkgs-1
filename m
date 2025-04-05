From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 11:41:04 +0000
Message-ID: <396271.rc2029848608@nixpkgs.nixlore.dev>
In-Reply-To: <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029848608
X-GitHub-Login: scriptod911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    hash = "sha256-yjyRB/4vnVXB8ZmicZxsrENCCUtp7bRR0YY5x0JtmTg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    dpkg
> +    autoPatchelfHook
> +    patchelf
> +    wrapGAppsHook3

This conflicts with the previous CI error which explicitly couldn't find wrapGAppsHook and suggested wrapGAppsHook3.  FDM isn't pure GTK (it uses Qt), wrapGAppsHook (and its variants) handle general desktop integration tasks (paths, icons, .desktop files, gsettings schemas) that Qt apps often still need. It's possible the CI environment had a temporary issue, or that wrapGAppsHook is now correctly aliased or available again in the specific Nixpkgs version the CI/reviewer is using.
