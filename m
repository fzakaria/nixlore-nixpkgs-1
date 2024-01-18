From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj-data: init at 1.16.0
Date: Thu, 18 Jan 2024 09:22:08 +0000
Message-ID: <280062.rc1457153879@nixpkgs.nixlore.dev>
In-Reply-To: <280062.rc1449375813@nixpkgs.nixlore.dev>
References: <280062@nixpkgs.nixlore.dev> <280062.rc1449375813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280062#discussion_r1457153879
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -58,6 +62,10 @@ stdenv.mkDerivation (finalAttrs: rec {
>  
>    doCheck = true;
>  
> +  postInstall = lib.optionalString withProjData ''
> +    cp -R ${proj-data}/* $out/share/proj/

> * GNU cp supports all of -R, -r, --recursive, and the last one is the most obvious.

Done. Thanks

> * If I understand correctly $out/share/proj doesn't exist at this point

Yes, it already exists and contains some files. No grid files should be hidden files, so I have no worries about not copying something what should be.

> * Quote variables for general safety.

I understand this point, but most of path variables in nixpkgs code (including the ones in this package) are not quoted. Nix store path can't contain any strange characters or spaces. I am leaving this unquoted for consistency.
