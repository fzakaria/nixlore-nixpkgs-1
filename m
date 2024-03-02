From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undbx: init at 0.22-unstable-2019-02-11
Date: Sat, 02 Mar 2024 19:01:02 +0000
Message-ID: <291663.rc1510021646@nixpkgs.nixlore.dev>
In-Reply-To: <291663.patch.bd84aa21a08e@nixpkgs.nixlore.dev>
References: <291663@nixpkgs.nixlore.dev> <291663.patch.bd84aa21a08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291663#discussion_r1510021646
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undbx/package.nix b/pkgs/by-name/un/undbx/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  patches = [
> +    # change Makefile.am to allow the GCC hardening.
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/u/undbx/0.21-4/debian/patches/010_fix-makefile.patch";
> +      hash = "sha256-tVrluH96R/LGhCnExaGUALm0BsPQtEuXduItnTHGL38=";
> +    })
> +  ];
> +

```suggestion
  postPatch = ''
    substituteInPlace Makefile.am \
      --replace-fail "-Werror" "" \
      --replace-fail "bin_SCRIPTS" "#bin_SCRIPTS"
  '';
```

i am not sure if sources.debian.org urls are stable
https://nixos.org/manual/nixpkgs/unstable/#fetchdebianpatch
suggests they are not.
