From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add lsof dependency on darwin
Date: Wed, 22 Jan 2025 11:22:25 +0000
Message-ID: <375407.rc1925154276@nixpkgs.nixlore.dev>
In-Reply-To: <375407.patch.4b2abf40c558@nixpkgs.nixlore.dev>
References: <375407@nixpkgs.nixlore.dev> <375407.patch.4b2abf40c558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375407#discussion_r1925154276
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -77,6 +79,14 @@ buildGo123Module {
>        moveToOutput "bin/derper" "$derper"
>        moveToOutput "bin/derpprobe" "$derper"
>      ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      wrapProgram $out/bin/tailscaled \

Maybe add a comment explaining why this is needed?
