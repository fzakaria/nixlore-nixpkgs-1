From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] edk2/OVMF: various fixes (cross), features (RISC-V), security updates (2023-11)
Date: Sun, 26 Nov 2023 01:31:29 +0000
Message-ID: <269877.rc1405288578@nixpkgs.nixlore.dev>
In-Reply-To: <269877.rc1405264151@nixpkgs.nixlore.dev>
References: <269877@nixpkgs.nixlore.dev> <269877.rc1405264151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269877#discussion_r1405288578
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -105,5 +118,6 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
>      license = lib.licenses.bsd2;
>      inherit (edk2.meta) platforms;
>      maintainers = with lib.maintainers; [ adamcstephens raitobezarius ];
> +    broken = stdenv.isDarwin;

I tried a bit but yeah, I think it can be fixed by moving to `CLANGDWARF` but I am not a big Darwin lover.
