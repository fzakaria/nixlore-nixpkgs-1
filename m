From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add a disableUnshare option
Date: Tue, 07 Jan 2025 10:46:29 +0000
Message-ID: <371387.rc1905266093@nixpkgs.nixlore.dev>
In-Reply-To: <371387.rc1904470861@nixpkgs.nixlore.dev>
References: <371387@nixpkgs.nixlore.dev> <371387.rc1904470861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371387#discussion_r1905266093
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

After consideration with @katexochen, we decided to disable it by default.
