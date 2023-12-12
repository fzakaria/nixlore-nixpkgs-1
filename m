From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: prefix libPath with lib in manifest builder
Date: Tue, 12 Dec 2023 23:42:04 +0000
Message-ID: <273779.rc1424687787@nixpkgs.nixlore.dev>
In-Reply-To: <273779.patch.f13c79788c80@nixpkgs.nixlore.dev>
References: <273779@nixpkgs.nixlore.dev> <273779.patch.f13c79788c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273779#discussion_r1424687787
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -170,13 +170,15 @@ backendStdenv.mkDerivation (
>        ''
>        # Handle the existence of libPath, which requires us to re-arrange the lib directory
>        + strings.optionalString (libPath != null) ''
> -        if [[ ! -d "${libPath}" ]] ; then
> -          echo "${finalAttrs.pname}: ${libPath} does not exist, only found:" >&2
> -          find "$(dirname ${libPath})"/ -maxdepth 1 >&2
> +        full_lib_path="lib/${libPath}"

I've also been wondering lately if it's better to pass this kind of values as environment variables instead of rendering them in the bash script, but that's not relevant rn I guess
