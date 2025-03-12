From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 15:51:15 +0000
Message-ID: <368929.rc1991802845@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r1991802845
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/glalby-go/default.nix b/pkgs/by-name/al/albyhub/glalby-go/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-w"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    case ${stdenv.hostPlatform.parsed.cpu.name} in
> +      x86_64|aarch64)
> +        cp -v "${src}/glalby/${stdenv.hostPlatform.parsed.cpu.name}-unknown-linux-gnu/libglalby_bindings.so" $out/lib/

If the package only supports Linux that should be reflected in meta.platforms
