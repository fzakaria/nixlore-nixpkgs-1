From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statping-ng: init at 0.92.0
Date: Fri, 28 Feb 2025 22:10:15 +0000
Message-ID: <371906.rc1976061492@nixpkgs.nixlore.dev>
In-Reply-To: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev> <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906#discussion_r1976061492
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  checkPhase = '''';
> +  postFixup = ''
> +    while read line; do
> +      remove-references-to -t $offlineCache "$line"
> +    done < <(find $out -type f -name '*.js.map' -or -name '*.js')
> +  '';
> +  meta = with lib; {
> +    description = "An updated drop-in for statping. A Status Page for monitoring your websites and applications with beautiful graphs, analytics, and plugins. Run on any type of environment.";

This description is way too long, see:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
