From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Wed, 31 Jul 2024 12:19:48 +0000
Message-ID: <327592.rc1698414491@nixpkgs.nixlore.dev>
In-Reply-To: <327592.rc1697992117@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev> <327592.rc1697992117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#discussion_r1698414491
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -20,27 +19,44 @@
>    xorg,
>  }:
>  
> -stdenvNoCC.mkDerivation (finalAttrs: {

I assume because the build fails if the user doesn’t override `src` in addition to `version` (because of hash mismatch)? That said, lately I’ve been preferring `let … in` over `finalAttrs` as well. Both `version` and `src` have to be overridden regardless of `finalAttrs` use, and in this case the user would also have to override `mitmCache` that does not depend on any fixed point.
