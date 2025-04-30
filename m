From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sherlock-launcher: init at 0.1.10
Date: Wed, 30 Apr 2025 10:02:11 +0000
Message-ID: <403004.rc2068354581@nixpkgs.nixlore.dev>
In-Reply-To: <403004.patch.61dee0330f46@nixpkgs.nixlore.dev>
References: <403004@nixpkgs.nixlore.dev> <403004.patch.61dee0330f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403004#discussion_r2068354581
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherlock-launcher/package.nix b/pkgs/by-name/sh/sherlock-launcher/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sqlite
> +    glib
> +    wayland
> +  ];
> +
> +  cargoHash = "sha256-053x0ChpE5MCYKzW/nJ29LzGnMgut2RLgb5KkTF17Vc=";
> +
> +  meta = with lib; {

Lets move out the `with lib;` to `with lib.maintainers;` to reduce it's scope to the minimum (this means using `lib.licenses`), see:
- #208242
