From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:43:29 +0000
Message-ID: <346043.rc1786875945@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786169029@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786169029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786875945
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-xcrun.nix
> @@ -0,0 +1,50 @@
> [...]
> +  stdenv,
> +  stdenvNoCC,
> +}:
> +
> +let
> +  plists = import ./plists.nix {
> +    inherit lib stdenvNoCC;
> +    xcodePlatform = if stdenvNoCC.hostPlatform.isMacOS then "MacOSX" else "iPhoneOS";

As far as I can tell, there is some iOS stuff in nixpkgs, and that’s it. I haven’t seen anything for the other platforms. I’m skeptical the iOS stuff that is there is very useful, but I try to play nice with it.
