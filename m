From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: enable darwin builds; also some of its derivatives (thunderbird, librewolf, floorp)
Date: Sat, 26 Oct 2024 14:10:34 +0000
Message-ID: <350384.rc1817858380@nixpkgs.nixlore.dev>
In-Reply-To: <350384.patch.cd813611a445@nixpkgs.nixlore.dev>
References: <350384@nixpkgs.nixlore.dev> <350384.patch.cd813611a445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350384#discussion_r1817858380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -535,27 +560,43 @@ buildStdenv.mkDerivation {
> [...]
> +  installTargets = lib.optionalString stdenv.hostPlatform.isDarwin "stage-package";
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    mkdir -p $out/Applications
> +    cp -r dist/${binaryName}/*.app $out/Applications
>  
> -  '' + lib.optionalString buildStdenv.hostPlatform.isLinux ''
> +    resourceDir=$(ls -d $out/Applications/*.app/Contents/Resources)

Consider instead, e.g.
```bash
appBundlePath=(dist/${binaryName}/*.app)
appBundle=''${appBundlePath[0]#dist/${binaryName}}
resourceDir=$out/Applications/$appBundle/Contents/Resources
```
This could then be reused in the other phases instead of globs or shelling out to `ls`.
