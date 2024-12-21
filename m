From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managarr: init at v0.4.2
Date: Sat, 21 Dec 2024 20:02:04 +0000
Message-ID: <367042.rc1894680172@nixpkgs.nixlore.dev>
In-Reply-To: <367042.rc1894596949@nixpkgs.nixlore.dev>
References: <367042@nixpkgs.nixlore.dev> <367042.rc1894596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367042#discussion_r1894680172
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-sZDkvIVFCilXNRhoeGudoPE+/62yIMElFoOx+XESWOA=";
> +  };
> +
> +  cargoHash = "sha256-owXHTMf7aI/QHUCls0udzpPXTCqB5urMPvrMBtQFCXM=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };

> Thinking about it, I'm not sure there is an easy way to quickly calculate a cargoHash or I'm just not reading correctly. `nix-update` mentions it, but I couldn't make it work locally, it would just update the version number.
> 
> Quickly glancing through some Rust packages, I don't see any making use of updateScript, so I have removed it.
> 
> Regarding the commit history, is it fine to keep it like this or should commits be squashed? I don't know if there's a consensus in nixpkgs.

In my experience, at least in node packages, that use an approach kinda similar, `gitUpdater` updates all these hashes just fine. I'd recommend you start packaging the version just before the last one then when you have something working then test with `maintainers/scripts/update.nix`.
