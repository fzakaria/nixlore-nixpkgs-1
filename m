From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauri-beta: init at 2.0.0-beta.17
Date: Fri, 03 May 2024 14:56:12 +0000
Message-ID: <308819.rc1589323383@nixpkgs.nixlore.dev>
In-Reply-To: <308819.patch.3acf70a7b04b@nixpkgs.nixlore.dev>
References: <308819@nixpkgs.nixlore.dev> <308819.patch.3acf70a7b04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308819#discussion_r1589323383
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tauri/beta.nix b/pkgs/development/tools/rust/cargo-tauri/beta.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # https://discourse.nixos.org/t/difficulty-using-buildrustpackage-with-a-src-containing-multiple-cargo-workspaces/10202
> +  sourceRoot = "${src.name}/tooling/cli";
> +
> +  cargoHash = "sha256-45R8oyWwI1rgclhC7jehZQrDEPanJPqLSpg0v6TimQo=";
> +
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isLinux [ glibc libsoup cairo gtk3 webkitgtk ]
> +    ++ lib.optionals stdenv.isDarwin [ CoreServices Security SystemConfiguration ];
> +  nativeBuildInputs = [ pkg-config ];

```suggestion
  nativeBuildInputs = [ 
    pkg-config
  ];

  buildInputs = [ 
    openssl
  ] 
  ++ lib.optionals stdenv.isLinux [ 
    glibc libsoup cairo gtk3 webkitgtk 
  ]
  ++ lib.optionals stdenv.isDarwin [ 
    CoreServices 
    Security 
    SystemConfiguration 
  ];
  
  strictDeps = true;
```
