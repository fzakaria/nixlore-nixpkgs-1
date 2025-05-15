From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] heimdall: Bring back the other platforms
Date: Thu, 15 May 2025 21:24:37 +0000
Message-ID: <407464.rc2091980972@nixpkgs.nixlore.dev>
In-Reply-To: <407464.r2845000939@nixpkgs.nixlore.dev>
References: <407464@nixpkgs.nixlore.dev> <407464.r2845000939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407464#discussion_r2091980972
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
> @@ -51,17 +49,16 @@ mkDerivation rec {
> [...]
> -      install -m644 ../OSX/README.txt $out/share/doc/heimdall/README.osx
> +      install -m644 ../README.md               $out/share/doc/heimdall/README.md
> +      install -m644 ../doc/*                   $out/share/doc/heimdall/
>      '';
>  
>    meta = with lib; {
>      broken = stdenv.hostPlatform.isDarwin;
> -    homepage = "http://www.glassechidna.com.au/products/heimdall/";

Removed this primarily because the new upstream removed the remaining donation links already.
The homepage links in the source code are still intact, but I feel like having (outdated) homepage links in the source code is significantly different from us advertising the link to the user.
