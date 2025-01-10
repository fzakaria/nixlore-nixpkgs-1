From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syzkaller: init at 0-unstable-2024-01-09
Date: Fri, 10 Jan 2025 20:54:16 +0000
Message-ID: <372671.rc1911345684@nixpkgs.nixlore.dev>
In-Reply-To: <372671.rc1911181672@nixpkgs.nixlore.dev>
References: <372671@nixpkgs.nixlore.dev> <372671.rc1911181672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372671#discussion_r1911345684
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syzkaller/package.nix b/pkgs/by-name/sy/syzkaller/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  go,
> +  ncurses,
> +}:
> +let
> +  rev = "67d7ec0a69193b2acbb8cdb5109d5505a9128ac5";

Thanks for the detailed explanation! Reading the comment, this clearly makes a lot of sense.

Re the passthru pattern; I'm not a huge fan of this, as it exposes these values that are quite internal to the package build in a way that a user might think it's meant to be consumed by him. I think we have a good compromise with how it currently is.
