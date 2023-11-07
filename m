From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Tue, 07 Nov 2023 10:13:58 +0000
Message-ID: <265556.rc1384685518@nixpkgs.nixlore.dev>
In-Reply-To: <265556.rc1384616616@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev> <265556.rc1384616616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#discussion_r1384685518
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
> @@ -25,10 +30,99 @@ perlPackages.buildPerlPackage rec {
> [...]
> +    URI
> +    URIFind
> +    UUIDTiny
> +    XMLParser
> +    XMLSimple
> +    YAMLLibYAML
> +  ]
> +  # ++ (lib.optional stdenv.isDarwin perlPackages.MacFSEvents)

This is the blocker for Darwin support, I just wasn't motivated to track down the apple sdk dependencies for this perlPackage. I'll move a reference to it to the bottom where I marked Darwin as broken in case someone wants to fix it.

Do you want me to remove the other commented modules as well? I suspect upstream will never get around to fixing them so they'll forever be in here.
