From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 09:44:52 +0000
Message-ID: <306767.rc1580771103@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc1580243138@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc1580243138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1580771103
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +, pkg-config
> +, python3
> +}: let
> +  shortrev = builtins.substring 0 9 rev;
> +in stdenv_32bit.mkDerivation rec {
> +  pname = "pd";
> +  version = shortrev;

That's not what upstream uses as a version number.

Upstream explicitly uses the hash: https://github.com/search?q=repo%3Afgsfdsfgs%2Fperfect_dark+VERSION_HASH&type=code

My goal here is that we never have confusion between the versions of upstream and NixOS.

Is this a hard rule that we can't use git revisions as version number?
