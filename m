From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 05:55:40 +0000
Message-ID: <310343.rc1597363774@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597363774
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -0,0 +1,79 @@
> [...]
> +    stdenv.mkDerivation (args // {
> +      installPhase = ''
> +        runHook preInstall
> +
> +        GHIDRA_HOME=$out/lib/ghidra/Ghidra/Extensions/${pname}
> +        mkdir -p $GHIDRA_HOME
> +        cp -r . $GHIDRA_HOME/ghidra_scripts
> +        cd $GHIDRA_HOME

Looking back at the changes again, I would remove this cd to prevent polluting the scope
