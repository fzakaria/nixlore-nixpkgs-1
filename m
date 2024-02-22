From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nosql-workbench: init at 3.11.0
Date: Thu, 22 Feb 2024 23:14:35 +0000
Message-ID: <290491.rc1500054487@nixpkgs.nixlore.dev>
In-Reply-To: <290491.rc1499811323@nixpkgs.nixlore.dev>
References: <290491@nixpkgs.nixlore.dev> <290491.rc1499811323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290491#discussion_r1500054487
X-GitHub-Login: SuperSandro2000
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

That would probably fail and since we are not giving any information out why the build failed, it might be actually harder to debug.
