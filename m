From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkosi: 22 -> 24.3-unstable-2024-08-28
Date: Tue, 03 Sep 2024 07:35:31 +0000
Message-ID: <338962.rc1741574584@nixpkgs.nixlore.dev>
In-Reply-To: <338962.rc1741559228@nixpkgs.nixlore.dev>
References: <338962@nixpkgs.nixlore.dev> <338962.rc1741559228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338962#discussion_r1741574584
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

Doesn't seem to work here, as it replaces `out` with the store path of the patch here:

```
/nix/store/pdd3zch8pljwhr9w92yv5k1gd2w5z037-0001-Use-wrapped-binaries-instead-of-Python-interpreter.patch/bin/mkosi-sandbox
```

Or can I somehow force it to evaluate in the outer derivation and then pass it down into the patch / replaceVars?
