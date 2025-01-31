From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Fri, 31 Jan 2025 10:00:16 +0000
Message-ID: <373461.rc1936978552@nixpkgs.nixlore.dev>
In-Reply-To: <373461.patch.29b2f8e32a91@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev> <373461.patch.29b2f8e32a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#discussion_r1936978552
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -49,7 +55,38 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      if [[ ! -z "$buildWebViewerFeatures" ]]; then
> +        buildWebViewerFeaturesCargoOption="--features $buildWebViewerFeatures"
> +        echo "Features passed to the web viewer build: $buildWebViewerFeatures"
> +      else
> +        echo "No features will be passed to the web viewer build"
> +      fi
> +      echo "Building the wasm web viewer for rerun's web_viewer feature"
> +      cargo run -p re_dev_tools -- build-web-viewer --no-default-features $buildWebViewerFeaturesCargoOption --release -g

Can quote the inputs; shouldn't cause trouble with the `--features=` form
```suggestion
      cargo run -p re_dev_tools -- build-web-viewer --no-default-features "$buildWebViewerFeaturesCargoOption" --release -g
```
