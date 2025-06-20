From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Fri, 20 Jun 2025 17:17:41 +0000
Message-ID: <418299.rc2159409476@nixpkgs.nixlore.dev>
In-Reply-To: <418299.patch.b13cf42a6b7c@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev> <418299.patch.b13cf42a6b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#discussion_r2159409476
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +          cp -r . $out/share/ccusage/
> +          cat > $out/bin/ccusage << EOF
> +    #!/bin/bash
> +    cd $out/share/ccusage
> +    exec ${bun}/bin/bun run ./src/index.ts "\$@"
> +    EOF
> +          chmod +x $out/bin/ccusage
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild

    ln -s ${ccusage-deps}/node_modules ./node_modules

    runHook postBuild
  '';
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/ccusage
    cp -r . $out/share/ccusage/
    cat > $out/bin/ccusage << EOF
    #!/bin/bash
    cd $out/share/ccusage
    exec ${bun}/bin/bun run ./src/index.ts "\$@"
    EOF
    chmod +x $out/bin/ccusage

    runHook postInstall
  '';
```
Don't revoke user's ability to extend phases without overwriting them.
