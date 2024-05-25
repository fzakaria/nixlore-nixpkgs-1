From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 18:26:18 +0000
Message-ID: <314652.rc1614798440@nixpkgs.nixlore.dev>
In-Reply-To: <314652.rc1614796628@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.rc1614796628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614798440
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/srec/default.nix b/pkgs/development/embedded/srec/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp srec2bin "$out/bin"
> +  '';
> +
> +  meta = {
> +    description = "Binaries to convert Motorola SREC (S-Record) hex files";
> +    homepage = "https://github.com/arkku/srec";
> +    license = lib.licenses.mit;
> +    platfroms = lib.platforms.linux;

It seems to me they're working fine, on darwin
```console
$ /nix/store/48sps2wvkcvh7djnyn91kdvb7xi231a9-srec/bin/bin2srec --help
Invalid argument: --help
kk_srec 2015-03-06 - Copyright (c) 2015 Kimmo Kulovesi
Usage: bin2srec [-a <address_offset>] [-o <out.bin>] [-i <in.srec>]
                [-b <bytes_in_address>] [-x <exec_start_address>]
                [-h <header_text>] [-v]
```
```console
$ /nix/store/48sps2wvkcvh7djnyn91kdvb7xi231a9-srec/bin/srec2bin --help
Invalid argument: --help
kk_srec 2015-03-06 - Copyright (c) 2015 Kimmo Kulovesi
Usage: srec2bin ([-a <address_offset>]|[-A]) [-o <out.bin>] [-i <in.srec>] [-v]
```
