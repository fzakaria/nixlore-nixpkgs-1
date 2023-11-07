From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Tue, 07 Nov 2023 09:27:30 +0000
Message-ID: <265556.rc1384616616@nixpkgs.nixlore.dev>
In-Reply-To: <265556.patch.ecbaf12b43f3@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev> <265556.patch.ecbaf12b43f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#discussion_r1384616616
X-GitHub-Login: jecaro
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

Is this a leftover comment? If not I understand this might be needed if we want to fix the Darwin version. As I don't think this is going to happen soon, I would just remove it. Commented code just adds confusion in my experience.
