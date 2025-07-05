From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimap2: cleanup and add correct 32-bit ARM flag
Date: Sat, 05 Jul 2025 15:42:42 +0000
Message-ID: <422475.rc2187385527@nixpkgs.nixlore.dev>
In-Reply-To: <422475.rc2187331804@nixpkgs.nixlore.dev>
References: <422475@nixpkgs.nixlore.dev> <422475.rc2187331804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422475#discussion_r2187385527
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimap2/package.nix b/pkgs/by-name/mi/minimap2/package.nix
> @@ -18,24 +21,36 @@ stdenv.mkDerivation rec {
> [...]
> +    install -m644 -Dt $out/share/man/man1 minimap2.1
> +    runHook postInstall
>    '';
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = minimap2;
> +    command = "minimap2 --version";
> +  };

Thanks, I thought `testVersion` was preferred, but `versionCheckHook` is probably more appropriate here so I followed your suggestion.
