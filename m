From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: 0.5.1 -> 0.5.4
Date: Sun, 01 Dec 2024 03:47:34 +0000
Message-ID: <360651.rc1864722506@nixpkgs.nixlore.dev>
In-Reply-To: <360651.patch.d0c07d78d12b@nixpkgs.nixlore.dev>
References: <360651@nixpkgs.nixlore.dev> <360651.patch.d0c07d78d12b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360651#discussion_r1864722506
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
> @@ -80,47 +75,33 @@ rustPlatform.buildRustPackage {
>    # Also modify tauri.conf.json so that it expects the resources at the new location
>    postPatch = ''
>      substituteInPlace ./tauri.conf.json \
> -      --replace '"distDir": "../dist",' '"distDir": "dist",' \
> -      --replace '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'
> +      --replace-fail '"frontendDist": "../dist",' '"frontendDist": "dist",' \
> +      --replace-fail '"beforeBuildCommand": "yarn run build",' '"beforeBuildCommand": "",'

```suggestion
```
I'd also recommend removing this patch and the split derivation for the front end. `cargo-tauri` and the hook should be able to handle the build itself using this information, as long as you move the `offlineCache` to this derivation and add `yarnConfigHook` to `nativeBuildInputs`

You can see an example of this with npm in the [hook's documentation](https://github.com/NixOS/nixpkgs/blob/7f86ed92ccae28a4fe69d8a62b6088766f3d9022/doc/hooks/tauri.section.md#example-code-snippet-tauri-hook-example-code-snippet)
