From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 01:04:11 +0000
Message-ID: <368404.rc1898168324@nixpkgs.nixlore.dev>
In-Reply-To: <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev> <368404.patch.d9a2008b64ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#discussion_r1898168324
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +    mv "$out/share/vim/vimfiles" "$vim"
> +    ln -sf "$vim" "$out/share/vim/vimfiles"
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libX11 ]}")
> +  '';

```suggestion
  NIX_LDFLAGS = [ "-lX11" ];
```
We can avoid this hack by forcing linkage at compile time

```console
$ ldd result/bin/ghostty
        linux-vdso.so.1 (0x00007ffd11ade000)
        libX11.so.6 => /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10/lib/libX11.so.6 (0x00007fce9daea000)
        libc.so.6 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so.6 (0x00007fce9d8e5000)
        libpthread.so.0 => /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libpthread.so.0 (0x00007fce9d8e0000)
        libxcb.so.1 => /nix/store/2j3c18398phz5c1376x2qvva8gx9g551-libxcb-1.17.0/lib/libxcb.so.1 (0x00007fce9d8b3000)
        /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/ld-linux-x86-64.so.2 => /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007fce9dc3c000)
        libXau.so.6 => /nix/store/hjbxiwsc587b8dc6v6pisa34aj10hq23-libXau-1.0.11/lib/libXau.so.6 (0x00007fce9d8ac000)
        libXdmcp.so.6 => /nix/store/c9gk656q2x8av467r06hcjag31drjfzh-libXdmcp-1.1.5/lib/libXdmcp.so.6 (0x00007fce9d8a4000)
```
