From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Sun, 25 Feb 2024 14:40:52 +0000
Message-ID: <291346.rc1501835058@nixpkgs.nixlore.dev>
In-Reply-To: <291346.rc1501816017@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev> <291346.rc1501816017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#discussion_r1501835058
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,lib}
> +    cp $src $out/lib/silverbullet.js
> +    printf '#!/usr/bin/env sh\nexec %s run -A --unstable-kv --unstable-worker-options %s "$@"\n' "${deno}/bin/deno" "$out/lib/silverbullet.js" > $out/bin/silverbullet

Thank you for the review.
I've externalized the script as suggested, though I'm not sure if the way I did it is what you had in mind.
