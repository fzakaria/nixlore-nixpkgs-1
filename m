From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Sat, 08 Mar 2025 00:07:53 +0000
Message-ID: <369559.rc1985862695@nixpkgs.nixlore.dev>
In-Reply-To: <369559.rc1985858999@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev> <369559.rc1985858999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#discussion_r1985862695
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -75,31 +79,38 @@ buildNpmPackage rec {
> [...]
> -      runCommand (builtins.baseNameOf patch) { nativeBuildInputs = [ patchutils_0_4_2 ]; } ''
> -        < ${patch} filterdiff -p1 --include=${lib.escapeShellArg cargoRoot}'/*' > $out
> -      ''
> -    ) patches;
> -    patchFlags = [ "-p4" ];
> -    sourceRoot = "${src.name}/${cargoRoot}";
> +    inherit pname version;
> +    inherit src cargoRoot patches;

That was what I did initially, but it gets formatted to one line/variable if there are more than 3 things in the same inherit statement. Should I still change it?
