From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.vadimcn.vscode-lldb: 1.10.0 -> 1.11.4
Date: Sun, 30 Mar 2025 16:50:53 +0000
Message-ID: <383013.rc2020199665@nixpkgs.nixlore.dev>
In-Reply-To: <383013.rc2019988989@nixpkgs.nixlore.dev>
References: <383013@nixpkgs.nixlore.dev> <383013.rc2019988989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383013#discussion_r2020199665
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh
> @@ -34,14 +36,14 @@ echo "$old_version -> $version"
> [...]
>  # update hashes
>  sed -E 's/\bversion = ".*?"/version = "'$version'"/' --in-place "$nixFile"
> -srcHash=$(nix-prefetch-github vadimcn vscode-lldb --rev "v$version" | jq --raw-output .hash)
> +srcHash=$(nix-prefetch-github vadimcn codelldb --rev "v$version" | jq --raw-output .hash)
>  sed -E 's#\bhash = ".*?"#hash = "'$srcHash'"#' --in-place "$nixFile"
> -cargoHash=$(nix-prefetch "{ sha256 }: (import $nixpkgs {}).vscode-extensions.vadimcn.vscode-lldb.adapter.cargoDeps.overrideAttrs (_: { outputHash = sha256; })")
> -sed -E 's#\bcargoHash = ".*?"#cargoHash = "'$cargoHash'"#' --in-place "$nixFile"
> +cargoHash=$(nurl --expr "(import $nixpkgs {}).vscode-extensions.vadimcn.vscode-lldb.adapter.cargoDeps.vendorStaging")

I wrote the reason in the commit message:
```
- Use nurl instead of nix-prefetch (the latter currently fails due to
  <https://github.com/msteen/nix-prefetch/issues/54>)
```
