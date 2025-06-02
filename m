From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pd-else: init at 1.0-rc13
Date: Mon, 02 Jun 2025 04:35:49 +0000
Message-ID: <413095.rc2120023874@nixpkgs.nixlore.dev>
In-Reply-To: <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
References: <413095@nixpkgs.nixlore.dev> <413095.patch.72e4f67a3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413095#discussion_r2120023874
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    mv else/ $out/else/
> +    rm -rf $out/include/ $out/lib/
> +  '';
> +
> +  postFixup = ''
> +    # Patch binaries.
> +    interpreter=$(cat $NIX_CC/nix-support/dynamic-linker)
> +    find $out -type f -executable -exec patchelf --set-interpreter $interpreter --set-rpath ${lib.makeLibraryPath buildInputs} {} \;

```suggestion
    find $out -type f -executable -exec patchelf --set-interpreter "$interpreter" --set-rpath ${lib.makeLibraryPath buildInputs} {} \;
```
