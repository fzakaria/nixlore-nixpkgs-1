From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux-sessionizer: 0.2.3 -> 0.3.0
Date: Sat, 23 Dec 2023 20:28:12 +0000
Message-ID: <276032.rc1435698389@nixpkgs.nixlore.dev>
In-Reply-To: <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
References: <276032@nixpkgs.nixlore.dev> <276032.patch.fea79f43d336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276032#discussion_r1435698389
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-sessionizer/default.nix b/pkgs/tools/misc/tmux-sessionizer/default.nix
> @@ -5,20 +5,32 @@
> [...]
> -  version = "0.2.3";
> +  name = "tmux-sessionizer";
> +  version = "0.3.0";
> +  mainProgram = "tms";
> +
> +in rustPlatform.buildRustPackage {
> +  pname = name;
> +  inherit version;

There seems to be a lot of formatting changes here, unrelated to the version bump. It would be nice if it could be split into two or potentially three commits, bumping the version, general cleanup and maybe adding yourself as a maintainer in the third one.
