From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_crosswords:_0.3.12_=E2=86=92_0.3.15?=
Date: Wed, 02 Jul 2025 07:27:33 +0000
Message-ID: <415376.rc2179328788@nixpkgs.nixlore.dev>
In-Reply-To: <415376.patch.f7e486a6ca16@nixpkgs.nixlore.dev>
References: <415376@nixpkgs.nixlore.dev> <415376.patch.f7e486a6ca16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415376#discussion_r2179328788
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libipuz/package.nix b/pkgs/by-name/li/libipuz/package.nix
> @@ -1,44 +1,60 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-8bFMtqRD90SF9uT39Wkjf0eUef+0HgyrqY+DFA/xutI=";
> +  };
> +
> +  cargoRoot = "libipuz/rust";
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) pname src version;
> +    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.cargoRoot}";

```suggestion
    inherit (finalAttrs) pname src version cargoRoot;
```

Can this work? Maybe you have to update hash
