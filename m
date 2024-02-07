From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-directory-connector: init GUI at 2023.10.0
Date: Wed, 07 Feb 2024 15:10:20 +0000
Message-ID: <284623.rc1481624986@nixpkgs.nixlore.dev>
In-Reply-To: <284623.patch.be7065f67354@nixpkgs.nixlore.dev>
References: <284623@nixpkgs.nixlore.dev> <284623.patch.be7065f67354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284623#discussion_r1481624986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden-directory-connector/default.nix b/pkgs/tools/security/bitwarden-directory-connector/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +      npm exec electron-builder -- \
> +        --dir \
> +        -c.electronDist=${electron}/libexec/electron \
> +        -c.electronVersion=${electron.version} \
> +        -c.npmRebuild=false
> +
> +      mkdir -p $out/share/bitwarden-directory-connector $out/bin
> +      cp -r dist/linux-unpacked/{locales,resources{,.pak}} $out/share/bitwarden-directory-connector

```suggestion
      cp -r dist/*-unpacked/{locales,resources{,.pak}} $out/share/bitwarden-directory-connector
```

according to ofborg this is linux-arm64-unpacked on aarch64-linux...

```
buildPhase completed in 1 minutes 24 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
  • electron-builder  version=24.6.3 os=5.15.145
  • loaded configuration  file=/build/source/electron-builder.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=linux arch=arm64 electron=28.1.4 appOutDir=dist/linux-arm64-unpacked
  • copying Electron  source=/nix/store/gny82l0fkhn92sd3wy58f0pagkdykf4c-electron-28.1.4/libexec/electron destination=/build/source/dist/linux-arm64-unpacked
cp: cannot stat 'dist/linux-unpacked/locales': No such file or directory
cp: cannot stat 'dist/linux-unpacked/resources': No such file or directory
cp: cannot stat 'dist/linux-unpacked/resources.pak': No such file or directory
error: builder for '/nix/store/0n3vc3swbp4hkwk9bdg1q9mgcxwa3hla-bitwarden-directory-connector-2023.10.0.drv' failed with exit code 1;
```
