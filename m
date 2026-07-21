From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuvc: clean up & unstable-2020-11-29 -> 0.0.7-unstable-2024-03-05
Date: Tue, 21 Jul 2026 17:00:19 +0000
Message-ID: <422310.rc3624100782@nixpkgs.nixlore.dev>
In-Reply-To: <422310.patch.27b2f9e31473@nixpkgs.nixlore.dev>
References: <422310@nixpkgs.nixlore.dev> <422310.patch.27b2f9e31473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422310#discussion_r3624100782
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libuvc/package.nix b/pkgs/by-name/li/libuvc/package.nix
> @@ -25,11 +25,11 @@ stdenv.mkDerivation {
> [...]
>      description = "Cross-platform library for USB video devices";
> -    platforms = platforms.linux;
> -    license = licenses.lgpl21Plus;
> -    maintainers = with maintainers; [ prusnak ];
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = with lib.maintainers; [ prusnak ];
>    };

Also LGTM, this specific use (`meta = with lib;`) has been [considered mostly harmless](https://github.com/NixOS/nixpkgs-vet/issues/236#issuecomment-4849033425), but given this is a cleanup PR, sounds fine.
