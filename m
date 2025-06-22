From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Sun, 22 Jun 2025 11:13:27 +0000
Message-ID: <417792.rc2160303661@nixpkgs.nixlore.dev>
In-Reply-To: <417792.rc2160243977@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.rc2160243977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2160303661
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ioq3-shareware/package.nix b/pkgs/by-name/io/ioq3-shareware/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  assets = runCommand "ioq3-assets" { } ''
> +    mkdir -p $out/share/ioquake3
> +    tail +356 ${apoint} | tar -zx baseq3
> +    tail +165 ${demo} | tar -zx -C baseq3 --strip-components=1 demoq3/pak0.pk3
> +    mv baseq3 $out/share/ioquake3/baseq3
> +  '';
> +in
> +ioquake3.overrideAttrs (old: {

Yes, or just a `withSharewareAssets` flag. The issue with overrideAttrs is that it makes the package depend on implementation details of the package it is overriding, and there's no way when looking at the code of the overridden package to know that other packages might be depending on those implementation details.  For out of tree stuff this is sometimes the best one can do, but in Nixpkgs we can just change the underlying package, so it's almost never worth accepting those disadvantages.
