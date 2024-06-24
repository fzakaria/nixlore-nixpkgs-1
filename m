From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckstation: 0.1.6658 -> 0.1.6759
Date: Mon, 24 Jun 2024 22:12:11 +0000
Message-ID: <322093.rc1651698846@nixpkgs.nixlore.dev>
In-Reply-To: <322093.rc1650672743@nixpkgs.nixlore.dev>
References: <322093@nixpkgs.nixlore.dev> <322093.rc1650672743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322093#discussion_r1651698846
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/sources.nix b/pkgs/by-name/du/duckstation/sources.nix
> @@ -0,0 +1,40 @@
> [...]
> +          mkdir -p .nixpkgs-auxfiles/
> +          git rev-parse HEAD > .nixpkgs-auxfiles/git_hash
> +          git rev-parse --abbrev-ref HEAD | tr -d '\r\n' > .nixpkgs-auxfiles/git_branch
> +          git describe --dirty | tr -d '\r\n' > .nixpkgs-auxfiles/git_tag
> +          git log -1 --date=iso8601-strict --format=%cd > .nixpkgs-auxfiles/git_date
> +          find $out -name .git -print0 | xargs -0 rm -fr
> +        '';
> +        hash = "sha256-HETo7mChBASnr5prPUWcOhS4TIESFdrs1haEXQpnuzs=";

Maybe it's better to merge both in the same file?
