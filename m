From: "eleloi" <eleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Sat, 21 Jun 2025 20:05:01 +0000
Message-ID: <418299.rc2160137838@nixpkgs.nixlore.dev>
In-Reply-To: <418299.patch.b13cf42a6b7c@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev> <418299.patch.b13cf42a6b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#discussion_r2160137838
X-GitHub-Login: eleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/share/ccusage
> +    cp -r . $out/share/ccusage/
> +    cat > $out/bin/ccusage << EOF
> +    #!/bin/bash

`#!/usr/bin/env bash` shoud work?

I see how `makeWrapper` can help to set the path to scripts, but in this case I just transform the `bun run <ts>` to a single executable file, because `claude-code-monitor-usage` needs this specific `ccusage` executable available.

Can we achieve it with a wrapper?
