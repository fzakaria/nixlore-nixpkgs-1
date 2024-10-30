From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: add darwin support
Date: Wed, 30 Oct 2024 16:56:48 +0000
Message-ID: <341988.rc1823045410@nixpkgs.nixlore.dev>
In-Reply-To: <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
References: <341988@nixpkgs.nixlore.dev> <341988.patch.ee8e2d9ac51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341988#discussion_r1823045410
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
> @@ -21,9 +23,11 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-HeFmQsgr6uHrWi6s5sMQ6n63a44Msarb5p0+wUzKFkE=";
>  
> -  nativeBuildInputs = [ pkg-config makeBinaryWrapper ];
> +  nativeBuildInputs = [ makeBinaryWrapper ] ++ lib.optionals stdenv.isLinux [ pkg-config ];

```suggestion
  nativeBuildInputs = [ makeBinaryWrapper ] ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
```
