From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janestreet: 0.16 -> 0.17
Date: Mon, 22 Jul 2024 17:00:34 +0000
Message-ID: <329201.rc1686863999@nixpkgs.nixlore.dev>
In-Reply-To: <329201.patch.f9e64424fcde@nixpkgs.nixlore.dev>
References: <329201@nixpkgs.nixlore.dev> <329201.patch.f9e64424fcde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201#discussion_r1686863999
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/merge-fmt/default.nix b/pkgs/applications/version-management/merge-fmt/default.nix
> @@ -15,6 +15,9 @@ buildDunePackage rec {
>  
>    buildInputs = [ cmdliner base stdio ];
>  
> +  # core v0.17 compatibility, obtained by `git diff -r 3e37827~2..3e37827`

There hasn't been a stable release of `merge-fmt`, but compatibility issues have been fixed in the tip of the Github repo. Perhaps instead of adding a patch file, we should just ditch the stable version and reference the tip in the `fetchurl` above? What should I use as the `version` in that case?
