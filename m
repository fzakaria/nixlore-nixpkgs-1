From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Mon, 26 May 2025 07:44:26 +0000
Message-ID: <410675.rc2106755039@nixpkgs.nixlore.dev>
In-Reply-To: <410675.patch.15f927506ce5@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev> <410675.patch.15f927506ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#discussion_r2106755039
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -21,57 +18,27 @@
> [...]
> -  postPatch = ''
> -    cp -r ${frontend}/dist server/frontend/dist
> -  '';
> -
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeDesktopItem

This doesn't belong here and causes a faliure both on linux and darwin.

Maybe you didn't know you could test your changes via `nix-build -A gcs` or `nix build .#gcs`?
