From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] passh: remove usage of pname
Date: Tue, 03 Jun 2025 17:38:55 +0000
Message-ID: <413279.rc2124507190@nixpkgs.nixlore.dev>
In-Reply-To: <413279.patch.c23d05cc867d@nixpkgs.nixlore.dev>
References: <413279@nixpkgs.nixlore.dev> <413279.patch.c23d05cc867d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413279#discussion_r2124507190
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passh/package.nix b/pkgs/by-name/pa/passh/package.nix
> @@ -16,16 +16,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  meta = {
>      homepage = "https://github.com/clarkwang/passh";
>      description = "Sshpass alternative for non-interactive ssh auth";
> -    license = licenses.gpl3;
> -    maintainers = [ maintainers.lovesegfault ];
> -    mainProgram = finalAttrs.pname;
> -    platforms = platforms.unix;
> +    license = lib.licenses.gpl3Plus;

Could you confirm that `gpl3Plus` was used, and not `gpl3` or `gpl3Only`? Sharing your investigation notes would be helpful, especially regarding license changes for existing packages.
