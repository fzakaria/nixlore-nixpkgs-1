From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vesktop: use a single store for all supported platforms
Date: Sun, 05 Nov 2023 22:10:55 +0000
Message-ID: <265659.rc1382659298@nixpkgs.nixlore.dev>
In-Reply-To: <265659.patch.cfc105bb59b5@nixpkgs.nixlore.dev>
References: <265659@nixpkgs.nixlore.dev> <265659.patch.cfc105bb59b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265659#discussion_r1382659298
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -16,27 +16,41 @@
> [...]
>    };
>  
> -  pnpm-deps = stdenvNoCC.mkDerivation {
> -    pname = "${pname}-pnpm-deps";
> -    inherit src version patches ELECTRON_SKIP_BINARY_DOWNLOAD;
> +  # NOTE: This requires pnpm 8.10.0 or newer
> +  # https://github.com/pnpm/pnpm/pull/7214
> +  pnpmDeps = assert lib.versionAtLeast nodePackages.pnpm.version "8.10.0"; stdenvNoCC.mkDerivation {

```suggestion
  pnpmDeps = 
    assert lib.versionAtLeast nodePackages.pnpm.version "8.10.0";
    stdenvNoCC.mkDerivation {
```
