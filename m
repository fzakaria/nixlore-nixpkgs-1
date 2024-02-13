From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Tue, 13 Feb 2024 11:36:53 +0000
Message-ID: <277811.rc1487686338@nixpkgs.nixlore.dev>
In-Reply-To: <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev> <277811.patch.47418c6b9b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#discussion_r1487686338
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -pr bin lib license.html license-redist.txt probes samples $out
> +    cp ${./forbid-desktop-item-creation} $out/bin/forbid-desktop-item-creation
> +    for i in attach integrate; do
> +        sed -i -e 's|profiler.sh|yourkit-java-profiler|' $out/bin/$i.sh

Use `substituteInPlace`
