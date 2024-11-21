From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Thu, 21 Nov 2024 18:25:04 +0000
Message-ID: <356826.rc1852652488@nixpkgs.nixlore.dev>
In-Reply-To: <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.patch.b44c88317a57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1852652488
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +      path = "${cargoRoot}/target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/bundle";
> +    in
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/bin
> +        mv ${path}/macos $out/Applications
> +        echo "#!${zsh}/bin/zsh" >> $out/bin/${name}
> +        echo "open -a $out/Applications/${name}.app" >> $out/bin/${name}

I think the normal way to do this is simply to copy the entire .app folder to $out(maybe share)?
