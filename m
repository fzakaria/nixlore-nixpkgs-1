From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Sun, 21 Jul 2024 04:13:26 +0000
Message-ID: <328785.rc1685633765@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.ae4d6326b052@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.ae4d6326b052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1685633765
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -582,6 +582,13 @@ self: super: {
> [...]
>    streamly-bytestring = dontCheck (doJailbreak super.streamly-bytestring);
>  
> +  streamly-core = appendPatch (pkgs.fetchpatch {
> +    url = "https://github.com/composewell/streamly/commit/437c6332a19580a1fe085d593f6bb60b3d9608f8.patch";
> +    hash = "sha256-z5v3MGLq2ELlTEGxfHcg2igAM2PC7whx6KIv1Uj2ujw=";
> +    includes = ["src/*" "streamly-core.cabal"];
> +    stripLen = 1;
> +  }) (doJailbreak super.streamly-core) ;

Could you leave a comment about why this patch is needed?  And ideally when you'd expect it can be removed.
