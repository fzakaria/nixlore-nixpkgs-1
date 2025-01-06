From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: explicitly enable Samba support in QEMU
Date: Mon, 06 Jan 2025 11:53:53 +0000
Message-ID: <371407.rc1904063138@nixpkgs.nixlore.dev>
In-Reply-To: <371407.patch.55418d875ec9@nixpkgs.nixlore.dev>
References: <371407@nixpkgs.nixlore.dev> <371407.patch.55418d875ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371407#discussion_r1904063138
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickemu/package.nix b/pkgs/by-name/qu/quickemu/package.nix
> @@ -40,7 +40,7 @@ let
>        pciutils
>        procps
>        python3
> -      qemu
> +      (qemu.override { smbdSupport = true; })

Should we consider the host platform as `qemu_full` does?

```suggestion
      (qemu.override { smbdSupport = lib.meta.availableOn stdenv.hostPlatform samba; })
```
