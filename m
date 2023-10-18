From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] CUDA EULA references
Date: Wed, 18 Oct 2023 09:07:39 +0000
Message-ID: <261720.rc1363525005@nixpkgs.nixlore.dev>
In-Reply-To: <261720.rc1363021761@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev> <261720.rc1363021761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720#discussion_r1363525005
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -164,11 +164,16 @@ backendStdenv.mkDerivation {
> [...]
>  
>    meta = {
> -    inherit description platforms;
> -    license = lib.licenses.unfree;
> +    inherit platforms;
> +    description = "${description}. By downloading and using the packages you accept the terms and conditions of the ${finalAttrs.meta.license.shortName}";
> +    license = lib.licenses.nvidiaCuda // {
> +      redistributable = true;

Do you mean the `// { redistributable = true; }` bit or the "By downloading and using ... " notice?
