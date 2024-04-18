From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 04:12:10 +0000
Message-ID: <304942.rc1569919849@nixpkgs.nixlore.dev>
In-Reply-To: <304942.patch.bd75a7b3cb26@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.patch.bd75a7b3cb26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1569919849
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednaffe/package.nix b/pkgs/by-name/me/mednaffe/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix PATH ':' "${mednafen}/bin"
> +    )
> +   '';
> +
> +  meta = {

Adding `with lib;` can make this look a little cleaner.
