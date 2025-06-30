From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-music-discord-rpc: init at 0.15.2
Date: Mon, 30 Jun 2025 04:22:39 +0000
Message-ID: <421083.rc2174186981@nixpkgs.nixlore.dev>
In-Reply-To: <421083.rc2174172840@nixpkgs.nixlore.dev>
References: <421083@nixpkgs.nixlore.dev> <421083.rc2174172840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421083#discussion_r2174186981
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-music-discord-rpc/package.nix b/pkgs/by-name/ap/apple-music-discord-rpc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp music-rpc.ts $out/bin
> +
> +    mkdir -p $out/Library/LaunchAgents
> +    cp scripts/moe.yuru.music-rpc.plist $out/Library/LaunchAgents
> +    /usr/bin/plutil -replace EnvironmentVariables.PATH -string "${deno}/bin:/usr/bin" $out/Library/LaunchAgents/moe.yuru.music-rpc.plist

Oh, sorry I didn't realize that, `plutil` is for modifying the property list (`.plist`) file that defines the `launchd` launch agent for this package. According to the upstream, `/usr/bin` is included in `PATH` for `osascript`. This property list file isn't really used by Nix or nix-darwin by default, but it's convenient to include it in the output so that a user may use it, since this package is intended to be run in the background at all times.
