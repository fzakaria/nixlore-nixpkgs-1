From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 18 Jun 2025 06:38:46 +0000
Message-ID: <417630.rc2153766690@nixpkgs.nixlore.dev>
In-Reply-To: <417630.rc2153050931@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.rc2153050931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153766690
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    for jar in $out/lib/*.jar; do
> +      CLASSPATH="\$CLASSPATH:\$jar"
> +    done
> +    exec ${jre}/bin/java -cp "\$CLASSPATH" com.structurizr.cli.StructurizrCliApplication "\$@"
> +    EOF
> +
> +    chmod +x $out/bin/structurizr-cli
> +  '';

The original zip also had a wrapper script and I figured to include my own since that one would not use our version of java. Perhaps there's another way indeed by using `makeWrapper` to still do this process for us, will have a look!
