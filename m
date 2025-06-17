From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 17 Jun 2025 19:50:01 +0000
Message-ID: <417630.rc2153050931@nixpkgs.nixlore.dev>
In-Reply-To: <417630.r2936907793@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.r2936907793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153050931
X-GitHub-Login: RossSmyth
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

`makeWrapper` (preferably through `makeBinaryWrapper`) instead of a a home-rolled wrapper.
