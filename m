From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Wed, 09 Jul 2025 16:09:58 +0000
Message-ID: <421200.rc2195424252@nixpkgs.nixlore.dev>
In-Reply-To: <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2195424252
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  installPhase = ''
> +        runHook preInstall
> +        mkdir -p $out
> +        cp -r bin lib $out/
> +        cat > $out/bin/jib <<EOF
> +    #!/usr/bin/env bash
> +    exec ${jre}/bin/java -cp "$out/lib/*" com.google.cloud.tools.jib.cli.JibCli "\$@"
> +    EOF

Use makeWrapper.  You can use --add-flags to pass these arguments.
