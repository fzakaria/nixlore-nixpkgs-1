From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Tue, 04 Jun 2024 05:56:36 +0000
Message-ID: <316431.rc1625391041@nixpkgs.nixlore.dev>
In-Reply-To: <316431.rc1624877962@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.rc1624877962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1625391041
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tigerjython";
> +  version = "2.39";
> +
> +  src = fetchurl {
> +    url = "https://tigerjython.ch/user/pages/download/TigerJython.tar.gz";
> +    hash = "sha256-rfksd3faLHaXS79PvbQEYLdVaO5/6/4Ytp23amya5zI=";
> +  };

Thank you for looking into this PR.

I had the same worries, that‘s why I tried to use github.com as intermediate storage (a few commit ago). Unfortunately I had to use git-lfs to store the 150MB tar.gz file - but I was not able to make git-lfs work with nix.

Let me talk to the developers, maybe there is a chance to store the .tar.gz as versioned files that can be accessed in a stable manner.
