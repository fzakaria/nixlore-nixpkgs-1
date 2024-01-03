From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Wed, 03 Jan 2024 23:38:03 +0000
Message-ID: <277221.rc1441096408@nixpkgs.nixlore.dev>
In-Reply-To: <277221.rc1438566568@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.rc1438566568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1441096408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -22,6 +22,7 @@ let
>        lib.optionalString (flag != null)
>          (lib.enableFeature (lib.elem f enabledFlavors) ("pinentry-" + flag));
>  
> +  # keep in sync with programs.gnupg.agent.pinentryFlavor

I've implemented the second option as this added the least amount of code.
