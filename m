From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 14:01:12 +0000
Message-ID: <383645.rc1963622053@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963622053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,199 +1,37 @@
> [...]
> -      emulators available, they all force you to choose between speed,
> -      features, or native UIs. Ghostty provides all three.
> +    text = ''
> +      options=( ${lib.concatStringsSep " " (lib.mapAttrsToList mkFlag settings)} )
> +      if [[ $# -gt 0 && "$1" == "+"* ]]; then
> +        ${ghostty-unwrapped}/bin/ghostty "$@"
> +      else
> +        ${ghostty-unwrapped}/bin/ghostty "''${options[@]}" "$@"

Should we use lib.getExe here?
