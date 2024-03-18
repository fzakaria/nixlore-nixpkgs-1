From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Mon, 18 Mar 2024 01:35:05 +0000
Message-ID: <295557.rc1527675958@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527492565@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527492565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527675958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,188 +13,243 @@ let cross = if crossSystem != null
> [...]
> -      ${lib.optionalString stdenv.targetPlatform.isx86_64 ''
> -        nuke-refs $out/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
> -      ''}
> +      nuke-refs $out/lib/system/*
> +      nuke-refs unpack/bin/*
> +
> +      # remove reference present in aarch64. however `@executable_path/../libobjc.A.dylib`
> +      # looks like perhaps should be `@executable_path/../lib/libobjc.A.dylib`

was able to remove CF as suggested by @reckenrode which removes the file from the bootstrap tools.
