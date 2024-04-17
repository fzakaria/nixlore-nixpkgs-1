From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: init module
Date: Wed, 17 Apr 2024 16:54:13 +0000
Message-ID: <300682.rc1569163280@nixpkgs.nixlore.dev>
In-Reply-To: <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev> <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682#discussion_r1569163280
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/etc/udev/rules.d
> +    cp ${src}/fanatec.rules $out/etc/udev/rules.d/99-fanatec.rules
> +
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
> +    cp hid-fanatec.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/etc/udev/rules.d
    cp ${src}/fanatec.rules $out/etc/udev/rules.d/99-fanatec.rules

    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
    cp hid-fanatec.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
    
    runHook postInstall
  '';
```

Don't forget to also add preInstall / postInstall hooks in the installPhase :)

See https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#phases-sec-stdenv-phases

> When overriding a phase, for example installPhase, it is important to start with runHook preInstall and end it with runHook postInstall, otherwise preInstall and postInstall will not be run. Even if you don't use them directly, it is good practice to do so anyways for downstream users who would want to add a postInstall by overriding your derivation.
