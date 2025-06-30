From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apple-music-discord-rpc: init at 0.15.2
Date: Mon, 30 Jun 2025 04:05:41 +0000
Message-ID: <421083.rc2174172840@nixpkgs.nixlore.dev>
In-Reply-To: <421083.patch.b5d10130996d@nixpkgs.nixlore.dev>
References: <421083@nixpkgs.nixlore.dev> <421083.patch.b5d10130996d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421083#discussion_r2174172840
X-GitHub-Login: acid-bong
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

`/usr/bin` does not exist in the sandbox, what is this phase supposed to to?
