From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: init at 0.4.0
Date: Wed, 22 May 2024 12:29:27 +0000
Message-ID: <313653.rc1609862634@nixpkgs.nixlore.dev>
In-Reply-To: <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
References: <313653@nixpkgs.nixlore.dev> <313653.patch.aea7d962d24e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313653#discussion_r1609862634
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gale/default.nix b/pkgs/games/gale/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-yo/Mcvrt/Kn1Zlz7lbL3n7eyT2L9dJA5PTGgWLuxJ9M=";
> +  };
> +
> +  npmDepsHash = "sha256-z0ax5xCDcEtiBKIyM+zdck4tnyeO9TUSpnlB+d3+0xE=";
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = src + "/src-tauri/Cargo.lock";

```suggestion
    lockFile = "${finalAttrs.src}" + "/src-tauri/Cargo.lock";
```
