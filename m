From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add wayland support
Date: Fri, 16 Aug 2024 16:32:45 +0000
Message-ID: <335099.rc1720067288@nixpkgs.nixlore.dev>
In-Reply-To: <335099.rc1719908304@nixpkgs.nixlore.dev>
References: <335099@nixpkgs.nixlore.dev> <335099.rc1719908304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335099#discussion_r1720067288
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
> @@ -34,13 +36,13 @@
>    withTarget ? "editor",
>    withTouch ? true,
>    withUdev ? true,
> +  withWayland ? true,

If i set it to false, then hydra will build it without wayland support and the package would be compiled locally if someone sets it to true, right (i'm not experienced with hydra etc.)?

I would like to avoid that and have wayland support enabled in the version that is built and served by hydra, so that wayland users don't have to undergo local compilation. As wayland is used by more and more people, i think that this is a worthy tradeoff.
