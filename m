From: "samschlegel" <samschlegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix krisp by using fhsEnv on linux
Date: Wed, 22 Oct 2025 15:08:12 +0000
Message-ID: <424232.rc2452436324@nixpkgs.nixlore.dev>
In-Reply-To: <424232.rc2199705768@nixpkgs.nixlore.dev>
References: <424232@nixpkgs.nixlore.dev> <424232.rc2199705768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424232#discussion_r2452436324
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

I know there was an electron upgrade recently so perhaps that fixed things? I've actually moved back to a fedora base + home-manager so if you want to make that change then go for it
