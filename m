From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: fix tests in darwin sandbox
Date: Thu, 24 Apr 2025 00:59:26 +0000
Message-ID: <401211.rc2057130656@nixpkgs.nixlore.dev>
In-Reply-To: <401211.patch.d8750e2b0a86@nixpkgs.nixlore.dev>
References: <401211@nixpkgs.nixlore.dev> <401211.patch.d8750e2b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401211#discussion_r2057130656
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
> @@ -63,6 +63,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "jj-cli"
>    ];
>  
> +  # taplo-cli (used in tests) always creates a reqwest client, which
> +  # requires configd access on macOS.
> +  sandboxProfile = ''

Overkill to gate this on `finalAttrs.doCheck`?
