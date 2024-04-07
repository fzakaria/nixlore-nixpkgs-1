From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sun, 07 Apr 2024 06:20:01 +0000
Message-ID: <300402.rc1554825272@nixpkgs.nixlore.dev>
In-Reply-To: <300402.rc1554561728@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.rc1554561728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554825272
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
> @@ -135,8 +144,18 @@ stdenv.mkDerivation {
> [...]
> -    # Store the new hash
> +    ls -al $out
> +    runHook postInstall
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    runHook postFixup

Hmm... fixed it with an exit trap. It actually needs to run after the last fixup due to autoPatchelf.
