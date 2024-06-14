From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 18:08:59 +0000
Message-ID: <311811.rc1640185195@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632390268@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640185195
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf2odt/package.nix b/pkgs/by-name/pd/pdf2odt/package.nix
> @@ -49,6 +49,10 @@ resholve.mkDerivation rec {
>        imagemagick
>        zip
>      ];
> +    execer = [
> +      # zip can exec; confirmed 2 invocations in pdf2odt don't
> +      "cannot:${zip}/bin/zip"

The global override was a mistake (but I'm glad you're scrubbing hard enough to notice).

When going back over it, I noticed user-controlled exec in the `-TT cmd/--unzip-command cmd` options:
> Use command cmd instead of 'unzip -tqq' to test an archive when the -T option is used."
