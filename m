From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 28 Feb 2024 22:16:50 +0000
Message-ID: <291897.rc1506730723@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1506730723
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      --replace 'GROUP="plugdev"' 'TAG+="uaccess", TAG+="udev-acl"'
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" "libinstall" ]
> +    ++ lib.optionals (!jlinkSupport) [ "CONFIG_JLINK_SPI=no" ]
> +    ++ lib.optionals (!gpioSupport) [ "CONFIG_LINUX_GPIO_SPI=no" ]
> +    ++ lib.optionals stdenv.isDarwin [ "CONFIG_ENABLE_LIBPCI_PROGRAMMERS=no" ]
> +    ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [ "CONFIG_INTERNAL_X86=no" "CONFIG_INTERNAL_DMI=no" "CONFIG_RAYER_SPI=no" ];

```suggestion
  makeTargets = [ "libinstall" ];
  
  makeFlags = [
    "PREFIX=$(out)"
  ] ++ lib.optionals (!jlinkSupport) [
    "CONFIG_JLINK_SPI=no" 
  ] ++ lib.optionals (!gpioSupport) [
    "CONFIG_LINUX_GPIO_SPI=no" 
  ] ++ lib.optionals stdenv.isDarwin [ 
    "CONFIG_ENABLE_LIBPCI_PROGRAMMERS=no" 
  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [ 
    "CONFIG_INTERNAL_X86=no" 
    "CONFIG_INTERNAL_DMI=no" 
    "CONFIG_RAYER_SPI=no" 
  ];
```
