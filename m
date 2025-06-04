From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.writers: update `writeNginxConfig` and add `writeProcessComposeConfig`
Date: Wed, 04 Jun 2025 01:07:39 +0000
Message-ID: <411275.rc2125222657@nixpkgs.nixlore.dev>
In-Reply-To: <411275.patch.0f9ca74796e3@nixpkgs.nixlore.dev>
References: <411275@nixpkgs.nixlore.dev> <411275.patch.0f9ca74796e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411275#discussion_r2125222657
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -1088,28 +1087,62 @@ rec {
> [...]
> 
> -  awkFormatNginx = builtins.toFile "awkFormat-nginx.awk" ''
> -    awk -f
> -    {sub(/^[ \t]+/,"");idx=0}
> -    /\{/{ctx++;idx=1}
> -    /\}/{ctx--}
> -    {id="";for(i=idx;i<ctx;i++)id=sprintf("%s%s", id, "\t");printf "%s%s\n", id, $0}
> -  '';

Yay for removing whatever this is lol
