From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: gitUpdater -> nix-update-script
Date: Fri, 07 Mar 2025 15:24:08 +0000
Message-ID: <387928.rc1985258167@nixpkgs.nixlore.dev>
In-Reply-To: <387928.patch.7e4bc62dda94@nixpkgs.nixlore.dev>
References: <387928@nixpkgs.nixlore.dev> <387928.patch.7e4bc62dda94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387928#discussion_r1985258167
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -301,14 +301,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    doInstallCheck = true;
>  
>    passthru = {
> -    updateScript = gitUpdater {
> -      rev-prefix = "v";
> -      ignoredVersions = "(*-pre|0.999999.0|0.9999-temporary)";
> -    };
> +    updateScript = nix-update-script { };

This should resolve https://github.com/NixOS/nixpkgs/pull/387928#discussion_r1985226790 :)

```suggestion
    updateScript = nix-update-script {
      extraArgs = [
        "--version-regex"
        "(?!.*(?:-pre|0\.999999\.0|0\.9999-temporary)$)(.+)"
      ];
    };
```
