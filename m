From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/by-name/{m,n}*: migrate to pyproject = true
Date: Wed, 09 Jul 2025 21:30:57 +0000
Message-ID: <423900.rc2196028642@nixpkgs.nixlore.dev>
In-Reply-To: <423900.patch.b29dc3a7c670@nixpkgs.nixlore.dev>
References: <423900@nixpkgs.nixlore.dev> <423900.patch.b29dc3a7c670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423900#discussion_r2196028642
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimeo/package.nix b/pkgs/by-name/mi/mimeo/package.nix
> @@ -12,30 +12,25 @@ in
> [...]
> -                "EXE_FILE = '${file}/bin/file'"
> +      --replace-fail "EXE_UPDATE_DESKTOP_DATABASE = 'update-desktop-database'" \
> +                     "EXE_UPDATE_DESKTOP_DATABASE = '${desktop-file-utils}/bin/update-desktop-database'" \
> +      --replace-fail "EXE_FILE = 'file'" \
> +                     "EXE_FILE = '${file}/bin/file'"
>    '';
>  
> -  installPhase = "install -Dm755 Mimeo.py $out/bin/mimeo";

This used to override the entire installation process.

The default behaviour also achieves the same goal, though through a proxy script, but it's fine.
