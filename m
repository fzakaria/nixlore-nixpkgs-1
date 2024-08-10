From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.29.0 -> 2.29.1
Date: Sat, 10 Aug 2024 23:16:19 +0000
Message-ID: <333637.rc1712800541@nixpkgs.nixlore.dev>
In-Reply-To: <333637.rc1712798512@nixpkgs.nixlore.dev>
References: <333637@nixpkgs.nixlore.dev> <333637.rc1712798512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333637#discussion_r1712800541
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
> @@ -7,21 +7,23 @@
> [...]
>      # vs. other filesystems because of unicode normalisation.
>      postFetch = ''
>        rm -r $out/tests/fixtures
>      '';
>    };
>  
> -  cargoHash = "sha256-qn1QDiYHcygomOFwFEy00wsMykrQ9/84Ed4nAUTlA1k=";
> +  cargoPatches = [ ./add-cargo-lock.patch ];

I think `add-cargo-lock.patch` is perfectly descriptive in this case. We have to deal with this for a lot of Rust packages in Nixpkgs as upstreams lack or remove their lock files. However, in this case the patch is unnecessary now, as 2.29.2 restored the `Cargo.lock` file.
