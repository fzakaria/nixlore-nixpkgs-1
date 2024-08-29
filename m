From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/binfmt: Add option to use static emulators when available
Date: Thu, 29 Aug 2024 00:18:10 +0000
Message-ID: <334859.rc1735418383@nixpkgs.nixlore.dev>
In-Reply-To: <334859.rc1734558390@nixpkgs.nixlore.dev>
References: <334859@nixpkgs.nixlore.dev> <334859.rc1734558390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334859#discussion_r1735418383
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -86,10 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  buildInputs = [ zlib glib pixman
> -    vde2 lzo snappy libtasn1
> -    gnutls nettle curl libslirp
> -  ]
> +  buildInputs = [ glib zlib ]
> +    ++ lib.optionals (!minimal) [ dtc pixman vde2 lzo snappy libtasn1 gnutls nettle libslirp ]
> +    ++ lib.optionals (!userOnly) [ curl ]

What I did:
1. Verify manually that for `!minimal && !userOnly` (i.e. all the normal qemus like qemu, qemu-full, qemu_kvm…), only the order of inputs changes (which is hopefully irrelevant).
2. qemu-user working as intended is covered by a test added here
3. For qemu-utils:
   * `nix build github:NixOS/nixpkgs/{c46d43c625f161d3bd22052a5f8f9df703d81be8,f69411bcfb0dd3565a19667fdf509bbadb38f008}#qemu-utils`
   * The sizes of the output binaries are all the same: `ls -l result*/bin/* | cut -d\  -f5- | sort`, so it's unlikely that some larger functionality went missing
   * Looking e.g. through `nix run nixpkgs#diffoscope result*/bin/qemu-storage-daemon` shows some probably irrelevant differences in the length of some dummy strings (Probably due to `error: derivation '…-qemu-utils-9.0.2.drv' may not be deterministic: output '…-qemu-utils-9.0.2' differs` -.-)
