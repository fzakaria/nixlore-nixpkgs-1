From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Fri, 31 Jan 2025 10:31:31 +0000
Message-ID: <373461.rc1937016291@nixpkgs.nixlore.dev>
In-Reply-To: <373461.patch.29b2f8e32a91@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev> <373461.patch.29b2f8e32a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#discussion_r1937016291
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -49,7 +55,38 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # If this doesn't exist, the build will fail. More information: https://github.com/rerun-io/rerun/issues/6028
> +  # The command is taken from https://github.com/rerun-io/rerun/blob/dd025f1384f9944d785d0fb75ca4ca1cd1792f17/pixi.toml#L198C72-L198C187
> +  # Note that cargoBuildFeatures reference what buildFeatures is set to in stdenv.mkDerivation,
> +  # so that user can easily create an overlay to set cargoBuildFeatures to what he needs
> +  preBuild = ''
> +    if [[ " $cargoBuildFeatures " == *" web_viewer "* ]]; then
> +      # transform the environment variable that is a space separated list into a comma separated list
> +      buildWebViewerFeatures=$(echo $buildWebViewerFeatures | tr ' ' ',')

Can avoid the subshell by using `${...// /,/}`; can use alternate value expansion for `--features`; can keep the input variable constant and modify something else instead:

```suggestion
      buildWebViewerFeaturesCargoOption=${buildWebViewerFeatures:+--features=}${buildWebViewerFeatures// /,}
```

When using subshell, consider quoting the variables
