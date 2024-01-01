From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: init at 0.10.1
Date: Mon, 01 Jan 2024 20:29:23 +0000
Message-ID: <278126.rc1439081161@nixpkgs.nixlore.dev>
In-Reply-To: <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
References: <278126@nixpkgs.nixlore.dev> <278126.patch.19e0a58bcc6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278126#discussion_r1439081161
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +, libdrm
> +, avahi
> +, libpulseaudio
> +, pkgs
> +}:
> +let
> +  # We need tiny_gltf.h and draco doesn't provide it
> +  tinygltf = pkgs.callPackage "${pkgs.path}/pkgs/development/libraries/draco/tinygltf.nix" {};

There's `draco = callpackage ... { tinygltf = callPackage ... }` in `all-packages.nix`. Now that there's more than 1 package using `tinygltf` it's only reasonable to introduce a top-level attribute for it?

EDIT: This would also address the ofborg issues I believe
