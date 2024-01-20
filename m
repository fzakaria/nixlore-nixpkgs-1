From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bankstown-lv2: init at 1.1.0
Date: Sat, 20 Jan 2024 14:16:07 +0000
Message-ID: <281307.rc1460463320@nixpkgs.nixlore.dev>
In-Reply-To: <281307.patch.6d06715011d9@nixpkgs.nixlore.dev>
References: <281307@nixpkgs.nixlore.dev> <281307.patch.6d06715011d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281307#discussion_r1460463320
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bankstown-lv2/package.nix b/pkgs/by-name/ba/bankstown-lv2/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    lv2
> +  ];

As far as I can tell, bankstown doesn't actually require `lv2` or `pkg-config` to find it. It uses the `lv2` create, which vendors the headers it uses (see https://github.com/RustAudio/rust-lv2/tree/develop/sys) and all other code is pure Rust.
