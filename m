From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Mon, 04 Mar 2024 12:47:45 +0000
Message-ID: <291897.rc1511112981@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1511090209@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1511090209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1511112981
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -24,26 +26,38 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://flashprog.org";
>      description = "Utility for reading, writing, erasing and verifying flash ROM chips";
> -    license = with licenses; [ gpl2 gpl2Plus ];
> -    maintainers = with maintainers; [ felixsinger ];
> -    platforms = platforms.all;
> +    license = with lib.licenses; [ gpl2 gpl2Plus ];
> +    maintainers = with lib.maintainers; [ felixsinger ];
> +    platforms = lib.platforms.all;

@AndersonTorres said in their review that nesting with statements is bad and I should change it to that. But I can also change it back if preferred.
