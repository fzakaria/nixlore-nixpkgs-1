From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chatterino2: generalize expression; chatterino7: init at 7.5.2; chatterino2: 2.5.1 -> 2.5.2
Date: Mon, 06 Jan 2025 03:02:29 +0000
Message-ID: <371181.rc1903601621@nixpkgs.nixlore.dev>
In-Reply-To: <371181.patch.0c2c428391eb@nixpkgs.nixlore.dev>
References: <371181@nixpkgs.nixlore.dev> <371181.patch.0c2c428391eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371181#discussion_r1903601621
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino2/package.nix b/pkgs/by-name/ch/chatterino2/package.nix
> @@ -1,49 +1,44 @@
> [...]
> -    '';
> -    homepage = "https://github.com/Chatterino/chatterino2";
> -    changelog = "https://github.com/Chatterino/chatterino2/blob/master/CHANGELOG.md";
> -    license = licenses.mit;
> -    platforms = platforms.unix;
> -    maintainers = with maintainers; [ rexim supa ];
> +let
> +  package = (callPackage ./common.nix { }).overrideAttrs {

overrideAttrs allow one to pass a function that receives finalAttrs

with that this let could be removed
