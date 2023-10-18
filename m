From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] CUDA EULA references
Date: Wed, 18 Oct 2023 09:16:01 +0000
Message-ID: <261720.rc1363535899@nixpkgs.nixlore.dev>
In-Reply-To: <261720.rc1363021761@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev> <261720.rc1363021761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720#discussion_r1363535899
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

I didn't put `redistributable = true` in the `nvidiaCuda` definition because we also use it for the `cudatoolkit` attribute, which is ambiguous about redistribution (we have to interpret the EULA to say it's redistributable). OTOH the binaries for `cudaPackages.cuda_*` and `cudaPackages.lib*` are fetched from the url which says `redist`, and there are multiple nvidia-adjacent sources which imply the intention to allow redistribution of that stuff.

Back to the code, I could move this into a separate definition, `nvidiaCudaRedist`. I'd still be doing `// { url = "..."; }` because I want the links to lead to package-specific files.

As for the notice, I put it in the package description, because licenses seem to only have two free-form fields: the `shortName`, and `fullName`, and the notice didn't seem to belong in either.
