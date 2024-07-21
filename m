From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 21 Jul 2024 18:16:09 +0000
Message-ID: <326677.rc1685789057@nixpkgs.nixlore.dev>
In-Reply-To: <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev> <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1685789057
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freej2me/package.nix b/pkgs/by-name/fr/freej2me/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    substituteInPlace src/sdl2/Makefile \
> +      --replace-fail "/usr/local" "${placeholder "out"}"
> +  '';
> +
> +  installPhase = let
> +    mk-script-bin = frondend: writeShellScriptBin frondend ''
> +      if [ ''$# -ne 3 ]; then
> +        echo "usage: ${frondend} [midlet] [width] [height]"

midlet is the java file provided to the script
