From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nosql-workbench: init at 3.11.0
Date: Thu, 22 Feb 2024 19:39:39 +0000
Message-ID: <290491.rc1499830920@nixpkgs.nixlore.dev>
In-Reply-To: <290491.rc1499811323@nixpkgs.nixlore.dev>
References: <290491@nixpkgs.nixlore.dev> <290491.rc1499811323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290491#discussion_r1499830920
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nosql-workbench/package.nix b/pkgs/by-name/no/nosql-workbench/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  buildInputs = with pkgs; [ jdk21 ];
> +
> +  # DMG file is using APFS which is unsupported by "undmg".
> +  # Fix found: https://discourse.nixos.org/t/help-with-error-only-hfs-file-systems-are-supported-on-ventura/25873/8
> +  # "undmg" issue: https://github.com/matthewbauer/undmg/issues/4
> +  unpackCmd = ''
> +    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi

@SuperSandro2000 When unpacking in this case, it should always be true as `src` could only download `.dmg` file (either for `amd64` or `arm64`). I like to think it as a guard to avoid mistake when updating package and potentially not passing a `dmg`. Which would fail either way (not sure though).
