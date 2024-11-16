From: "Simon-Laux" <Simon-Laux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-desktop: 1.46.8 -> 1.48.0
Date: Sat, 16 Nov 2024 07:02:43 +0000
Message-ID: <355575.rc1844925567@nixpkgs.nixlore.dev>
In-Reply-To: <355575.rc1844914024@nixpkgs.nixlore.dev>
References: <355575@nixpkgs.nixlore.dev> <355575.rc1844914024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355575#discussion_r1844925567
X-GitHub-Login: Simon-Laux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
> @@ -65,55 +55,50 @@ buildNpmPackage rec {
> [...]
> +      -c.electronDist=${electron.dist} \
> +      -c.electronVersion=${electron.version}
> +
> +    pushd packages/target-electron/dist/linux-unpacked/resources/app.asar.unpacked
>      rm node_modules/@deltachat/stdio-rpc-server-*/deltachat-rpc-server
> -    ln -s ${lib.getExe deltachat-rpc-server} node_modules/@deltachat/stdio-rpc-server-linux-*
> -  '';
> +    ln -s ${lib.getExe deltachat-rpc-server} node_modules/@deltachat/stdio-rpc-server-*

yes. _I first thought generating a `@deltachat/stdio-rpc-server-<os>-<arch>/package.json` might be necessary for detection_, but looks like it already finds it just fine.
