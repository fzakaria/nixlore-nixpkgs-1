From: "xarvex" <xarvex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencord: include `package.json` checked by Vesktop
Date: Sun, 27 Apr 2025 09:53:40 +0000
Message-ID: <402225.rc2062580385@nixpkgs.nixlore.dev>
In-Reply-To: <402225.rc2062579060@nixpkgs.nixlore.dev>
References: <402225@nixpkgs.nixlore.dev> <402225.rc2062579060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402225#discussion_r2062580385
X-GitHub-Login: xarvex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
>    installPhase = ''
>      runHook preInstall
>  
> +    cp package.json $out # Presence is checked by Vesktop.

Thanks for the catch! I guess I was too confident that I matched the override I had in https://github.com/NixOS/nixpkgs/pull/399932#issuecomment-2822161210, so that is on me. Ran through the build with that done, and all seems well.
