From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Fri, 30 May 2025 13:32:05 +0000
Message-ID: <408461.rc2115938563@nixpkgs.nixlore.dev>
In-Reply-To: <408461.r2881376794@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev> <408461.r2881376794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#discussion_r2115938563
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    install -Dm644 Binaries/Digits/*.txt -t "$out"/lib/y-cruncher/Binaries/Digits/
> +    install -Dm644 Custom\ Formulas/*.cfg -t "$out"/lib/y-cruncher/Custom\ Formulas/
> +
> +    mkdir -p "$out"/bin/
> +    echo "#!/bin/bash" > "$out"/bin/y-cruncher
> +    echo "exec ${placeholder "out"}/lib/y-cruncher/y-cruncher \$@" >> "$out"/bin/y-cruncher
> +    chmod 755 "$out"/bin/y-cruncher
> +    patchShebangs "$out"/bin/y-cruncher

Why does this need a custom script wrapping it? Cant we use `makeWrapper` or simply use a symlink?
