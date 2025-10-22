From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix krisp by using fhsEnv on linux
Date: Wed, 22 Oct 2025 12:18:09 +0000
Message-ID: <424232.rc2451892616@nixpkgs.nixlore.dev>
In-Reply-To: <424232.rc2199705768@nixpkgs.nixlore.dev>
References: <424232@nixpkgs.nixlore.dev> <424232.rc2199705768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424232#discussion_r2451892616
X-GitHub-Login: nezia1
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

Hey, I tried running the binary directly from your PR `result/bin/Discord`, removed those two flags and it seemed to run just fine? I'm not sure if they changed anything but your PR works for me. When was the application crashing for you?
