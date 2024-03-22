From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 22 Mar 2024 14:49:21 +0000
Message-ID: <298048.rc1535714758@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1535714758
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    ./configure --enable-all
> +  '';
> +  buildPhase = ''
> +    make -j $(nproc)
> +  '';
> +  installPhase = ''
> +    cp -R bin/. $out
> +  '';

Have you tried the default `install` target? There Makefile seems to do the right thing. This would also install man pages and development headers.

The `bin/limine` tool seems to refer to the EFI files anyhow. That means they also need to be installed (which is what the normal install target does).

tl;dr

Remove the manual `installPhase`. 

Add `outputs = [ "out" "doc" "dev" "man" ];` to only install what people need.
