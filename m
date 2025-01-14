From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lanzaboote-tool: use tag in src, do not reference src, remove with lib in meta, add update script, 0.3.0 -> 0.4.1
Date: Tue, 14 Jan 2025 20:53:12 +0000
Message-ID: <368246.rc1915585656@nixpkgs.nixlore.dev>
In-Reply-To: <368246.patch.193179855be7@nixpkgs.nixlore.dev>
References: <368246@nixpkgs.nixlore.dev> <368246.patch.193179855be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368246#discussion_r1915585656
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
> @@ -48,12 +52,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    license = licenses.gpl3Only;
> -    mainProgram = "lzbt";
> -    maintainers = with maintainers; [
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
>        raitobezarius
>        nikstur
>      ];

There is a comment saying "wait for 0.4.0" here below. We should check other platforms as part of the update.
