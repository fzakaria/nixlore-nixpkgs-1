From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkosi: 22 -> 24.3-unstable-2024-08-28
Date: Tue, 03 Sep 2024 07:50:41 +0000
Message-ID: <338962.rc1741594461@nixpkgs.nixlore.dev>
In-Reply-To: <338962.rc1741559228@nixpkgs.nixlore.dev>
References: <338962@nixpkgs.nixlore.dev> <338962.rc1741559228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338962#discussion_r1741594461
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
> @@ -38,34 +40,51 @@ let
> [...]
> +    ++ lib.optional withQemu (
> +      replaceVars ./0003-Fix-QEMU-firmware-path.patch {
> +        QEMU_FIRMWARE = "${qemu}/share/qemu/firmware";
> +      }
> +    );
> +
> +  postPatch = ''
> +    # As we need the $out reference, we can't use `replaceVars` here.

I think it's still easier to follow along than having *that many* `substituteInPlaces`, like @philiptaron mentioned. I don't think we need to get rid of `substituteInPlace` entirely, but the whole `postPatch` block (without formatting of an kind) being minimal seems like a good trade-off to me.
