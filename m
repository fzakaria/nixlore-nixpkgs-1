From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbattbar: fix build with gcc 14, refactor
Date: Mon, 10 Mar 2025 11:54:21 +0000
Message-ID: <388567.rc1987139141@nixpkgs.nixlore.dev>
In-Reply-To: <388567.patch.d1b07b4644c5@nixpkgs.nixlore.dev>
References: <388567@nixpkgs.nixlore.dev> <388567.patch.d1b07b4644c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388567#discussion_r1987139141
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbattbar/package.nix b/pkgs/by-name/xb/xbattbar/package.nix
> @@ -4,19 +4,18 @@
> [...]
>  
>    # The current active upstream of xbattbar seems to be the Debian source
>    # repository.
>    src = fetchgit {
>      url = "https://salsa.debian.org/debian/xbattbar.git";
> -    rev = "upstream/${version}";
> -    sha256 = "10w7gs0l4hzhdn38yqyr3az7n4ncmfnd6hhhly6lk5dg7k441ck6";
> +    rev = "upstream/${finalAttrs.version}";

There is a matching tag for this: https://salsa.debian.org/debian/xbattbar/-/tags.
The sha256 hash matches the one already included in this commit, so this should be fine.
This change should be squashed into the refactor commit.
