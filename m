From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonmail-bridge-gui: init at 3.9.1
Date: Tue, 19 Mar 2024 12:57:20 +0000
Message-ID: <295600.rc1530314687@nixpkgs.nixlore.dev>
In-Reply-To: <295600.rc1527201502@nixpkgs.nixlore.dev>
References: <295600@nixpkgs.nixlore.dev> <295600.rc1527201502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295600#discussion_r1530314687
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "protonmail-bridge-gui";
> +
> +  inherit (protonmail-bridge) version src;
> +
> +  patches = [
> +    ./use-nix-googletest.patch
> +    ./designator-order-fix.patch
> +  ];

The patches are Nix specific workarounds that I won't be requesting a merge for upstream, but I'll add explanatory comments. There are open PRs [re: offline builds](https://github.com/ProtonMail/proton-bridge/pull/441), and even re: the [antiquated ICU version](https://github.com/ProtonMail/proton-bridge/pull/347) but I think my patches are simpler and more specific to Nix.
