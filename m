From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 12:53:48 +0000
Message-ID: <396271.rc2029862243@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2029848608@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2029848608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029862243
X-GitHub-Login: dtomvan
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

@emaryn it's using both bundled qt6 and gtk3. I'm currently in the process of replacing those with in-tree packages. Then using `kdePackages.wrapQtAppsHook` (as it's mainly a Qt app) should do the trick. I'll post @scriptod911 a link to a gist with the changes, as it's not really an easy patch to convey through GitHub's review system.
