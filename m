From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: refactor to use ophcrack
Date: Mon, 29 Jul 2024 06:43:11 +0000
Message-ID: <327030.rc1694665132@nixpkgs.nixlore.dev>
In-Reply-To: <327030.patch.c30be260a965@nixpkgs.nixlore.dev>
References: <327030@nixpkgs.nixlore.dev> <327030.patch.c30be260a965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327030#discussion_r1694665132
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -1,73 +1 @@
> [...]
> -    license = with licenses; [ gpl2Plus ];
> -    maintainers = with maintainers; [ tochiaha ];
> -    mainProgram = "ophcrack-cli";
> -    platforms = platforms.all;
> -  };
> -}
> -
> +{ ophcrack }: ophcrack.override { enableGui = false; }

put `ophcrack-cli = ophcrack.override { enableGui = false; }` in all-packages.nix. Don't use this.
