From: "samschlegel" <samschlegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix krisp by using fhsEnv on linux
Date: Tue, 22 Jul 2025 17:33:34 +0000
Message-ID: <424232.rc2223324086@nixpkgs.nixlore.dev>
In-Reply-To: <424232.rc2199705768@nixpkgs.nixlore.dev>
References: <424232@nixpkgs.nixlore.dev> <424232.rc2199705768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424232#discussion_r2223324086
X-GitHub-Login: samschlegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -88,132 +89,164 @@ let
> [...]
> +      ${lib.optionalString enableAutoscroll ''
> +        AUTOSCROLL_FLAGS="--enable-blink-features=MiddleClickAutoscroll"
> +      ''}
> +      
> +      # Execute Discord
> +      exec ${discordDir}/${binaryName} \
> +        --no-sandbox \
> +        --disable-gpu-sandbox \

So this seems to be common between other electron apps, and the only other solution I've found seems to be not putting it in a sandbox, or using something like the Flathub version does with https://github.com/refi64/zypak to wrap Chromium in a way that it works in a nested sandbox. I don't see any specific usages of this tool in nixpkgs but perhaps there's another option.

At this point though this works well enough for my use cases so I won't personally be looking into other paths
