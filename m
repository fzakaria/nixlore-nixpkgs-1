From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PCBox: init at r14275.86b6d80
Date: Tue, 28 May 2024 21:28:17 +0000
Message-ID: <315257.rc1617910642@nixpkgs.nixlore.dev>
In-Reply-To: <315257.rc1616680200@nixpkgs.nixlore.dev>
References: <315257@nixpkgs.nixlore.dev> <315257.rc1616680200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315257#discussion_r1617910642
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcbox/default.nix b/pkgs/applications/emulators/pcbox/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  enableNewDynarec ? enableDynarec && stdenv.hostPlatform.isAarch,
> +  enableVncRenderer ? false,
> +  unfreeEnableDiscord ? false,
> +  unfreeEnableRoms ? false,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "PCBox";

Oops, sorry, I simply missed this entirely; I guess I was looking for 'lowercase' and not 'uppercase'. Interestingly, despite that this has been documented for [over 15 years](https://github.com/NixOS/nixpkgs/commit/eb9ff07031d8b1845d6d84579d1b19481977e319) I could've sworn this wasn't the case.

I wonder if I should go back and fix the `pname` on packages I maintain now that I know this.
