From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: add lsof dependency on darwin
Date: Wed, 22 Jan 2025 17:24:41 +0000
Message-ID: <375407.rc1925700700@nixpkgs.nixlore.dev>
In-Reply-To: <375407.rc1925154276@nixpkgs.nixlore.dev>
References: <375407@nixpkgs.nixlore.dev> <375407.rc1925154276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375407#discussion_r1925700700
X-GitHub-Login: josh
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

Sure thing, just pushed 4b2abf40c55821bada2664aff7474a77812a9bce
