From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 16:21:23 +0000
Message-ID: <350817.rc1815338912@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814126411@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815338912
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -59,6 +91,5 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.gpl2;
>      maintainers = with lib.maintainers; [ AndersonTorres greg ];
> -    platforms = lib.platforms.unix;

Sword attempts to support building on every platform for which there is a C compiler available. If there's one it's still not succeeding on, I'd like to look into it before I set it as not supported on that platform.
