From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 15:42:29 +0000
Message-ID: <272380.rc1428121046@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428117719@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428117719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428121046
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -138,6 +84,6 @@ in stdenv.mkDerivation {
>      ];
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ expipiplus1 ma27 ];
> -    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

it's related to lines 66-69. Previously, two sets of deps were maintained - one for linux-aarch64, one for linux-x86_64. Presumably, Darwin wasn't supported because the author didn't have such a builder or didn't want to maintain more hashes. My changes allow all 4 sets of deps (`{linux,darwin}-{x86_64,aarch64}`) to be stored in one deps.json, so the supported platforms list can now be extended. Of course, if it turns out it can't *actually* be built on those platforms, this can be reverted.
