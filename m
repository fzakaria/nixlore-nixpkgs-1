From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Tue, 20 Feb 2024 20:24:03 +0000
Message-ID: <289999.rc1496447925@nixpkgs.nixlore.dev>
In-Reply-To: <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev> <289999.patch.a5c2fa9641a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#discussion_r1496447925
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -1,149 +1,234 @@
> [...]
> -    makeWrapper "$out/libexec/${pname}/ovftool.bin" "$out/bin/ovftool" \
> -      --set-default LC_CTYPE C.UTF-8 \
> -      --prefix LD_LIBRARY_PATH : "$out/lib"
> +    makeWrapper "$out/libexec/ovftool" "$out/bin/ovftool" \
> +  '' + lib.optionalString stdenv.isLinux ''
> +    --prefix LD_LIBRARY_PATH:"$out/lib"
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    --prefix DYLD_LIBRARY_PATH:"$out/lib"

I think you're supposed to use `VARIABLE SEP VALUE` here, like `DYLD_LIBRARY_PATH : "$out/lib"`
