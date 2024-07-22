From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add shell override for NixOS bash location
Date: Mon, 22 Jul 2024 19:44:56 +0000
Message-ID: <272711.rc1687062801@nixpkgs.nixlore.dev>
In-Reply-To: <272711.patch.30afb728b4eb@nixpkgs.nixlore.dev>
References: <272711@nixpkgs.nixlore.dev> <272711.patch.30afb728b4eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272711#discussion_r1687062801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
> @@ -238,6 +238,7 @@ in {
>  
>        [nss]
>        homedir_substring = /home
> +      override_shell = /run/current-system/sw/bin/bash

```suggestion
      default_shell = ${getExe bash}
      shell_fallback = ${getExe bash}
```

https://jhrozek.fedorapeople.org/sssd/1.13.0/man/sssd.conf.5.html
