From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Thu, 21 Nov 2024 20:48:16 +0000
Message-ID: <356826.rc1852869254@nixpkgs.nixlore.dev>
In-Reply-To: <356826.rc1852649648@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.rc1852649648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1852869254
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  postPatch = ''
> +    rm ${cargoRoot}/Cargo.lock
> +    cp ${./Cargo.lock} ${cargoRoot}/Cargo.lock
> +    chmod 755 ${cargoRoot}/Cargo.lock
> +  '';
> +  # remove macOS signing
> +  postConfigure = ''
> +    ${lib.getExe jq} 'del(.bundle.macOS.signingIdentity, .bundle.macOS.hardenedRuntime)' src-tauri/tauri.conf.json > tmp.json

I mean more like that it is safe for it to both read and write to the same file at once. It's unsafe to do for some programs but maybe not jq
