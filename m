From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgssglue: 0.4 -> 0.9; build from source
Date: Fri, 26 Jul 2024 08:39:04 +0000
Message-ID: <330095.rc1692712935@nixpkgs.nixlore.dev>
In-Reply-To: <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
References: <330095@nixpkgs.nixlore.dev> <330095.patch.d265ac739de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330095#discussion_r1692712935
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgssglue/default.nix b/pkgs/development/libraries/libgssglue/default.nix
> @@ -1,14 +1,32 @@
> [...]
>  
> +  preConfigure = "./bootstrap";
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    libtool
> +  ];

Did not test this but in most cases this should work.

```suggestion
  nativeBuildInputs = [
    autoreconfHook
  ];
```
