From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freshBootstrapTools: remove overlay, prune tools, use tar.xz archive
Date: Sun, 17 Mar 2024 12:55:33 +0000
Message-ID: <295557.rc1527501476@nixpkgs.nixlore.dev>
In-Reply-To: <295557.rc1527492565@nixpkgs.nixlore.dev>
References: <295557@nixpkgs.nixlore.dev> <295557.rc1527492565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295557#discussion_r1527501476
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

this is an artifact and was introduced in a previous change. i added the comment as it looks wrong but i haven't written test code to figure out what the deal is with tbd files. suggestions are welcome.

do i just link to a tbd file like i would a dylib?  i think yes.
