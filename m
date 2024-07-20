From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] john: disable unfree code by default
Date: Sat, 20 Jul 2024 16:47:25 +0000
Message-ID: <328680.rc1685497227@nixpkgs.nixlore.dev>
In-Reply-To: <328680.rc1685481951@nixpkgs.nixlore.dev>
References: <328680@nixpkgs.nixlore.dev> <328680.rc1685481951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328680#discussion_r1685497227
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -131,7 +133,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "John the Ripper password cracker";
> -    license = licenses.gpl2Plus;
> +    license = [ licenses.gpl2Plus ] ++ lib.optionals enableUnfree [ licenses.unfree ];

Just sent #328698 to add the unrar license.
Also there is an open tracking issue to possibly build redistributable packages (#83884)
