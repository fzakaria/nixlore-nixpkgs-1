From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Wed, 25 Dec 2024 02:33:40 +0000
Message-ID: <368017.rc1897054122@nixpkgs.nixlore.dev>
In-Reply-To: <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.patch.8999ddeb1af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1897054122
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengamepadui/package.nix b/pkgs/by-name/op/opengamepadui/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  dontStrip = withDebug;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    export GODOT="${godot_4}/bin/godot4"
> +    export GODOT_VERSION=$($GODOT --version | grep -o '[0-9].*[0-9]\.' | sed 's/\.$//')
> +    export GODOT_RELEASE=$($GODOT --version | grep -oP '^[0-9].*?[a-z]\.' | grep -oP '[a-z]+')

This might be a very stupid question: why can't we just directly get the version and release via `godot_4.version`?
