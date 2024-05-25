From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python package fixes
Date: Sat, 25 May 2024 22:50:47 +0000
Message-ID: <311156.rc1614918486@nixpkgs.nixlore.dev>
In-Reply-To: <311156.rc1600092252@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev> <311156.rc1600092252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156#discussion_r1614918486
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgroup-utils/default.nix b/pkgs/development/python-modules/cgroup-utils/default.nix
> @@ -1,30 +1,34 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "peo3";
>      repo = "cgroup-utils";
>      rev = "v${version}";
> -    sha256 = "0qnbn8cnq8m14s8s1hcv25xjd55dyb6yy54l5vc7sby5xzzp11fq";
> +    hash = "sha256-2IVw/+/FL33YLpQU783yrZQmexGbwaCRJqEibBmyy2I=";
>    };

Added the importCheck, but tests don't work as they need to access the filesystem(`/sys`) when the module is imported, and therefore don't work in Nix's environment. I set `doCheck = false;` and added a comment explaining why.
