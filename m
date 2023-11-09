From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Thu, 09 Nov 2023 07:55:43 +0000
Message-ID: <264716.rc1387610914@nixpkgs.nixlore.dev>
In-Reply-To: <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1387610914
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "will8211";
> +    repo = pname;
> +    rev = "65793c237553bf657af2f2248d2a2dc84169f5c4";
> +    hash = "sha256-MtHsoZvUpYPQ5O9CJC7TwcOQOT4ATfyNpoozWYSlI7Q=";
> +    # Needed for setuptools-scm to detect version
> +    leaveDotGit = true;

I think this will break things. I tried to use this and the stuff in `.git` can change if new commits are added which will make the hash not match. If this is an active repository they you'll see build errors due to hash mismatch when new commits are added and someone tries to do a build.

i tried to use leaveDotGit and had to remove it because it was causing build breakages.
https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742160118
