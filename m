From: "VoidNoi" <VoidNoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serenityos-emoji-font: init at 0-unstable-2025-05-31
Date: Sat, 28 Jun 2025 08:40:16 +0000
Message-ID: <407778.rc2173174946@nixpkgs.nixlore.dev>
In-Reply-To: <407778.rc2173151283@nixpkgs.nixlore.dev>
References: <407778@nixpkgs.nixlore.dev> <407778.rc2173151283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407778#discussion_r2173174946
X-GitHub-Login: VoidNoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serenityos-emoji-font/package.nix b/pkgs/by-name/se/serenityos-emoji-font/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  nativeBuildInputs = [ pixart2svg ];
> +
> +  buildInputs = with python3Packages; [
> +    imageio
> +    nanoemoji
> +    numpy
> +  ];

So `strictDeps = true` basically makes it so that the dependencies I put on `buildInputs` are not available for the `buildPhase` and viceversa with `nativeBuildInputs`, and this is good because otherwise it can break cross-compilation. That's what I understood from [this commit](https://github.com/NixOS/nixpkgs/pull/354949/commits/5381526c2f499a8e76bd49784dd61d4fd7028df1) which is the only place I found info about it. Did I get it right? Also shouldn't this be the default then?
