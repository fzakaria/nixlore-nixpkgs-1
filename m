From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 24 Nov 2023 10:29:34 +0000
Message-ID: <269551.rc1404195710@nixpkgs.nixlore.dev>
In-Reply-To: <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404195710
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,81 @@
> [...]
> +      return 1;
> +    }
> +    EOF
> +    mkdir -p $out/{${libDir},lib/tmpfiles.d}
> +    $CC main.c -o $out/${libDir}/${ldsoBasename}
> +    cat <<EOF >$out/lib/tmpfiles.d/nixos-stub-ld-${system}.conf
> +    L+ /${libDir}/${ldsoBasename} - - - - $out/${libDir}/${ldsoBasename}
> +    EOF

Please just configure tmpfilesd using the NixOS options.
