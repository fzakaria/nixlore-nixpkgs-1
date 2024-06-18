From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 20:09:33 +0000
Message-ID: <318712.rc1644999246@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.d559eed93af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1644999246
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      else
> +        let
> +          doubleColon = "::";
> +          piecesMax = 8;
> +          pieces = lib.strings.splitString ":" addr;
> +          piecesNoEmpty = lib.lists.remove "" pieces;
> +          piecesNoEmptyLen = builtins.length piecesNoEmpty;
> +          emptyCnt = builtins.length pieces - builtins.length piecesNoEmpty;

emptyCnt is only used once in line 38, so I think we should move it directly into the local scope. I also think that we should call this emptyCount since everything else is written out and it's only internal anyways.
