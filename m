From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.1.2 -> 2.2.0; {nixf,nixt}: init
Date: Sat, 01 Jun 2024 19:19:52 +0000
Message-ID: <316394.rc1623268550@nixpkgs.nixlore.dev>
In-Reply-To: <316394.patch.361faf65e9a6@nixpkgs.nixlore.dev>
References: <316394@nixpkgs.nixlore.dev> <316394.patch.361faf65e9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316394#discussion_r1623268550
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -1,103 +1,154 @@
> [...]
> +        # FIXME: doing regression tests on nixpkgs-fmt which is obviously unneeded
> +        nixpkgs-fmt
> +      ];
> +
> +      env = {
> +        CXXFLAGS = "-include ${nix.dev}/include/nix/config.h";
> +        # https://github.com/nix-community/nixd/blob/2.2.0/nixd/tools/nixd/test/lit.cfg.py#L16
> +        # FIXME: missing environment variable will be sent to lit with Null, causing a TypeError

Seems to be a bug, I may fix it in the next release.
