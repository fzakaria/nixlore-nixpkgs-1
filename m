From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add a disableUnshare option
Date: Mon, 06 Jan 2025 18:05:53 +0000
Message-ID: <371387.rc1904472985@nixpkgs.nixlore.dev>
In-Reply-To: <371387.rc1904470861@nixpkgs.nixlore.dev>
References: <371387@nixpkgs.nixlore.dev> <371387.rc1904470861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371387#discussion_r1904472985
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
> @@ -29,6 +29,10 @@
>    bubblewrap,
>    autoconf,
>    gnupg,
> +
> +  # Disable the unshare RPM plugin, which can be useful if
> +  # RPM is ran within the Nix sandbox.
> +  disableUnshare ? false,

I am hesitant to change the default given that this'd break the current default behaviour that people might be depending upon. (Even though I doubt that, as I see package managers from Nix to be used rarely)
