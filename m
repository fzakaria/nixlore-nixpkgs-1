From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Sun, 24 Nov 2024 21:01:46 +0000
Message-ID: <309096.rc1855537419@nixpkgs.nixlore.dev>
In-Reply-To: <309096.patch.45641b910784@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.patch.45641b910784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1855537419
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +      url = "https://download.brother.com/welcome/dlf103618/dcpt310pdrv-${finalAttrs.version}-0.i386.deb";
> +      sha256 = "0g9hylmpgmzd6k9lxjy32c7pxbzj6gr9sfaahxj3xzqyar05amdx";
> +    };
> +  in
> +  {
> +    inherit src;
> +    pname = "cups-brother-dcpt310";
> +    version = "1.0.1";

```suggestion
stdenvNoCC.mkDerivation (finalAttrs:
  {
    pname = "cups-brother-dcpt310";
    version = "1.0.1";

    src = fetchurl {
      url = "https://download.brother.com/welcome/dlf103618/dcpt310pdrv-${finalAttrs.version}-0.i386.deb";
      sha256 = "0g9hylmpgmzd6k9lxjy32c7pxbzj6gr9sfaahxj3xzqyar05amdx";
    };
```
