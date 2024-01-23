From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Tue, 23 Jan 2024 09:16:56 +0000
Message-ID: <283123.rc1462957973@nixpkgs.nixlore.dev>
In-Reply-To: <283123.rc1462934799@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.rc1462934799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1462957973
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -1,29 +1,46 @@
> [...]
> +   };
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnatprove";
> +
> +  version = "fsf-${gnat_version}";

My intention was to have the branch name in the package name to make clear on which gcc version this gnatprove is based.
For the last 3 versions (11.2, 12, 13) there where no additional commits later on that branch.

What do you think of `gnatprove-fsf-13_12db22e854`? So including the short hash of that commit?
Or `gnatprove-fsf-12_2022-05-25` with the date?
