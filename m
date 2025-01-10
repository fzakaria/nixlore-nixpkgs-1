From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-01-10
Date: Fri, 10 Jan 2025 01:50:28 +0000
Message-ID: <372532.rc1909666174@nixpkgs.nixlore.dev>
In-Reply-To: <372532.patch.d4ef63592ab4@nixpkgs.nixlore.dev>
References: <372532@nixpkgs.nixlore.dev> <372532.patch.d4ef63592ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372532#discussion_r1909666174
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -877,12 +877,6 @@ in
> [...]
>  
>    vusted = prev.vusted.overrideAttrs (_: {
> -    postConfigure = ''
> -      cat ''${rockspecFilename}
> -      substituteInPlace ''${rockspecFilename} \
> -        --replace-fail '"luasystem = 0.2.1",' "'luasystem >= 0.2',"
> -    '';
> -

Newest rockspec is more lenient and just checks for a minimum version that matches what we have in nixpkgs.
