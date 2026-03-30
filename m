From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Mon, 30 Mar 2026 08:52:52 +0000
Message-ID: <333546.rc3008427153@nixpkgs.nixlore.dev>
In-Reply-To: <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev> <333546.patch.230998b48fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#discussion_r3008427153
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -1,29 +1,337 @@
> [...]
> +    done
> +
> +    mkdir -p "$out/bin"
> +    cat > "$out/bin/stats" <<WRAPPER
> +    #!/bin/sh
> +    open -a "$out/Applications/Stats.app" "\$@"
> +    WRAPPER
> +    chmod +x "$out/bin/stats"

There's already a helper for this - see for example https://github.com/NixOS/nixpkgs/pull/500850/changes#diff-94ff7a9a14d0cb2f5edc1b7c9a1d99337f142ea52fb24cb7752f2acf36f52bb9R210
