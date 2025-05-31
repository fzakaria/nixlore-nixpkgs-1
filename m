From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] y-cruncher: init at 0.8.6.9545
Date: Sat, 31 May 2025 04:30:53 +0000
Message-ID: <408461.rc2117235587@nixpkgs.nixlore.dev>
In-Reply-To: <408461.rc2115938563@nixpkgs.nixlore.dev>
References: <408461@nixpkgs.nixlore.dev> <408461.rc2115938563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408461#discussion_r2117235587
X-GitHub-Login: ghost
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

[Shellcheck double quoting](https://www.shellcheck.net/wiki/SC2086)

In this specific case `$out` is not going to be problematic though since it won't have spaces or other characters, so I'm open to just removing it in that case.
