From: "samschlegel" <samschlegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: fix krisp by using fhsEnv on linux
Date: Fri, 11 Jul 2025 06:06:14 +0000
Message-ID: <424232.rc2199705768@nixpkgs.nixlore.dev>
In-Reply-To: <424232.patch.4d68add87c87@nixpkgs.nixlore.dev>
References: <424232@nixpkgs.nixlore.dev> <424232.patch.4d68add87c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424232#discussion_r2199705768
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

Yeah, this definitely seems non-ideal lol. Hopefully there's some other way around the zygote/GPU launch issues?
