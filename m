From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 14:54:38 +0000
Message-ID: <413095.rc2121407322@nixpkgs.nixlore.dev>
In-Reply-To: <413095.rc2121144598@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.rc2121144598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2121407322
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    mv else/ $out/else/
> +    rm -rf $out/include/ $out/lib/
> +  '';
> +
> +  postFixup = ''
> +    # Patch binaries.
> +    interpreter=$(cat $NIX_CC/nix-support/dynamic-linker)
> +    find $out -type f -executable -exec patchelf --set-interpreter "$interpreter" --set-rpath ${lib.makeLibraryPath buildInputs} {} \;

@eclairevoyant 

```error: auto-patchelf could not satisfy dependency lua.l_amd64 wanted by /nix/store/wy89a6ynm70bnqmws9qifsw26blk9amv-pd-else-1.0-rc13/else/else.l_amd64```

There are cases where one of the dynamic libraries link to another one in the same directory (and they are not in the lib directory). Is there a way to do this with `autoPatchelfHook`?
