From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Wed, 06 Aug 2025 20:39:59 +0000
Message-ID: <419337.rc2258247190@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2258247190
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -3,38 +3,30 @@
> [...]
> -    #define LAST_COMMIT_POSITION "${revNum} (${revShort})"
> 
> -    #endif  // OUT_LAST_COMMIT_POSITION_H_
> -  '';
> -
> -in
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {

When you amended this commit (af1e45d0891f4c815ec2ab166921b04ae4abed92), you did not remove the `finalAttrs` you previously introduced here.
It is unused, so please remove it, as `finalAttrs` comes with a performance penalty.

Please also update the commit message, as "_gn: make revNum and revShort overridable_" does not reflect what is being done here.
