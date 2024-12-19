From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.32.08 -> 6.34.00
Date: Thu, 19 Dec 2024 03:04:49 +0000
Message-ID: <342062.rc1891073511@nixpkgs.nixlore.dev>
In-Reply-To: <342062.rc1890910797@nixpkgs.nixlore.dev>
References: <342062@nixpkgs.nixlore.dev> <342062.rc1890910797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342062#discussion_r1891073511
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -81,37 +81,37 @@ stdenv.mkDerivation rec {
>      pkg-config
>      git
>    ];
> -  propagatedBuildInputs = [ nlohmann_json ];

Ok, then let's propagate the `nlohmann_json` input in any case, like you suggested in your PR:

Yes, `nlohmann_json` is part of the public REve API:
https://github.com/root-project/root/blob/a4a2590c97a1f31f254bfa112f8f4f5326264d51/graf3d/eve7/inc/ROOT/REveElement.hxx#L26

It's to support JSON IO of custom REve elements. Maybe there would have been a way to abstact the JSON library away better, but this is how it is for now so we have to deal with it
