From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] traefik: 3.0.4 -> 3.1.2, fix CVE-2024-45410
Date: Tue, 24 Sep 2024 14:27:02 +0000
Message-ID: <344222.rc1773463825@nixpkgs.nixlore.dev>
In-Reply-To: <344222.rc1773434859@nixpkgs.nixlore.dev>
References: <344222@nixpkgs.nixlore.dev> <344222.rc1773434859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344222#discussion_r1773463825
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
> @@ -1,17 +1,26 @@
> [...]
> +  patches = [
> +    # https://github.com/traefik/traefik/pull/11077
> +    (fetchpatch2 {
> +      name = "traefik-fix-CVE-2024-45410.patch";
> +      url = "https://github.com/Scrumplex/traefik/commit/21f0062a6d570f12ce51646cacdcb28178d8be6f.patch";
> +      hash = "sha256-Va0NYYAZcHVIRPm0CSpTUDPkPraaqJa65ttHUJR2ME8=";
> +    })
> +  ];

I already tried that, but it was in a similar state as the fix commit, where it was committed to the v2 branch and caused many (and many more) conflicts when reverted on v3.

See https://github.com/traefik/traefik/pull/11035
