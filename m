From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: Add optional wayland support
Date: Fri, 12 Jul 2024 14:54:23 +0000
Message-ID: <324217.rc1676060560@nixpkgs.nixlore.dev>
In-Reply-To: <324217.patch.a04d89c8140b@nixpkgs.nixlore.dev>
References: <324217@nixpkgs.nixlore.dev> <324217.patch.a04d89c8140b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324217#discussion_r1676060560
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -19,10 +20,12 @@
> [...]
>    libpcap,
>    libslirp,
> +  wayland,
>  
>    enableDynarec ? with stdenv.hostPlatform; isx86 || isAarch,
>    enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
>    enableVncRenderer ? false,
> +  enableWayland ? false,

```suggestion
  enableWayland ? stdenv.isLinux,
```

The aur package always enables wayland so it should be fine https://aur.archlinux.org/packages/86box?all_deps=1#pkgdeps

Also add `86Box:` to the commit message.
