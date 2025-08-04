From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Mon, 04 Aug 2025 15:37:53 +0000
Message-ID: <421200.rc2251860203@nixpkgs.nixlore.dev>
In-Reply-To: <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2251860203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  versionCheckProgram = "${placeholder "out"}/bin/jib";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    cp -r lib $out/
> +    makeWrapper ${jre}/bin/java $out/bin/jib \
> +      --add-flags "-cp $(find $out/lib -name '*.jar' | tr '\n' ':') com.google.cloud.tools.jib.cli.JibCli"

Can't we hardcode the binaries here instead of finding them on every startup?
