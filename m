From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: fix compilation with rust 1.80
Date: Thu, 15 Aug 2024 12:28:02 +0000
Message-ID: <334818.rc1718333795@nixpkgs.nixlore.dev>
In-Reply-To: <334818.patch.91b4c602cc51@nixpkgs.nixlore.dev>
References: <334818@nixpkgs.nixlore.dev> <334818.patch.91b4c602cc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334818#discussion_r1718333795
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -43,6 +43,8 @@ rustPlatform.buildRustPackage rec {
>    };
>  
>    postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock

Could also be an `ln -s` but doesn't really matter.
