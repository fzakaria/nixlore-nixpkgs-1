From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhexedit2: init at 0.8.9
Date: Tue, 03 Dec 2024 21:49:01 +0000
Message-ID: <343340.rc1868410688@nixpkgs.nixlore.dev>
In-Reply-To: <343340.rc1865001640@nixpkgs.nixlore.dev>
References: <343340@nixpkgs.nixlore.dev> <343340.rc1865001640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343340#discussion_r1868410688
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhexedit2/package.nix b/pkgs/by-name/qh/qhexedit2/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    for file in $(find . -name '*.so'); do
> +      cp $file $out/lib
> +    done
> +
> +    # Copy all .cpp files to $out/include
> +    for file in $(find . -name '*.cpp'); do
> +      cp $file $out/include
> +    done

According to `nix-locate -r '/include.*\.cpp$'`, copying `.cpp` files seems to be common, and since `qhexedit2` can be used as a library, arguably they should be copied. I guess the `.o` files don't need to be copied if the `.so` files are.
