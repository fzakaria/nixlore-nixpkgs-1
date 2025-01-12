From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-messages: fix PIE hardening
Date: Sun, 12 Jan 2025 00:07:30 +0000
Message-ID: <372768.rc1912318073@nixpkgs.nixlore.dev>
In-Reply-To: <372768.rc1912281709@nixpkgs.nixlore.dev>
References: <372768@nixpkgs.nixlore.dev> <372768.rc1912281709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372768#discussion_r1912318073
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ] ++ lib.optionals withDocumentation [ "devdoc" ];
>  
> +  patches = [
> +    ./fix-pie.patch

Alrighty, section got added since the last time I had a deep look at `pkgs/CENTRIBUTING.md` that properly details when & why to do this: https://github.com/NixOS/nixpkgs/blob/2c8f8a719a9018a43984062272ebf5772dc786d6/pkgs/README.md#vendoring-patches

Are we in a rush to get this resolved? Otherwise I'd just wait abit for upstream to respond to the PR, to see if we can avoid adding the patch to Nixpkgs.
