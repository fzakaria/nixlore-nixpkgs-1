From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Sun, 22 Jun 2025 07:05:45 +0000
Message-ID: <417792.rc2160243977@nixpkgs.nixlore.dev>
In-Reply-To: <417792.patch.ac370e2cb75a@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.patch.ac370e2cb75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2160243977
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

Generally we shouldn't need to resort to overrideAttrs in Nixpkgs. From the perspective of the original package, it's spooky action at a distance. Would be preferable to extract a common function with a defined interface that could be used to build both, or integrate them into a single package expression with an overridable flag.
