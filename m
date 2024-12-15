From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/actual: init at 24.10.1
Date: Sun, 15 Dec 2024 10:27:15 +0000
Message-ID: <347825.rc1885646135@nixpkgs.nixlore.dev>
In-Reply-To: <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
References: <347825@nixpkgs.nixlore.dev> <347825.patch.3bbabb4932e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347825#discussion_r1885646135
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      export HOME=$(mktemp -d)
> +      yarn config set enableTelemetry 0
> +      yarn config set cacheFolder $out
> +      yarn config set --json supportedArchitectures "$SUPPORTED_ARCHITECTURES"
> +      yarn

Unfortunately this will only build the native libraries for the current platform, meaning the content hash will vary (as seen by ofborg).

I already tried to fix it (by building in the package derivation), but couldn't make it work.
