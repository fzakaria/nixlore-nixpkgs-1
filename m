From: "nikitax44" <nikitax44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: init at 1.0.20240711
Date: Sat, 07 Sep 2024 17:53:32 +0000
Message-ID: <331598.rc1748823954@nixpkgs.nixlore.dev>
In-Reply-To: <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
References: <331598@nixpkgs.nixlore.dev> <331598.patch.45c4b954aff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331598#discussion_r1748823954
X-GitHub-Login: nikitax44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "apply-patches"
> +    "module"
> +  ];
> +
> +  makeFlags =
> +    kernel.makeFlags
> +    ++ [ "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ]
> +    ++ lib.optional (lib.versionAtLeast kernel.version "5.6") "KERNEL_SOURCE_DIR=${kernel.src}";

`kernel.src` does not work on my system.

`kernel.src` is `«derivation /nix/store/1ydcb00j8j88s97q9dlbcpwzack0ijg6-linux-6.6.47.tar.xz.drv»`

I was able to fix it by using
```nix
stdenv.mkDerivation {
  inherit (kernel) src version;
  pname = "kernel-source";

  phases = [
    "unpackPhase"
    "installPhase"
  ];

  installPhase = ''
    mkdir $out
    mv * $out
  '';
}
```
instead of `kernel.src`. It probably isn't the most correct and/or clean solution tho.
