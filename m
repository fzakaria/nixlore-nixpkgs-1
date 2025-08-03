From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tabby-terminal: init at 1.0.233
Date: Sun, 03 Aug 2025 20:26:58 +0000
Message-ID: <425256.rc2250124466@nixpkgs.nixlore.dev>
In-Reply-To: <425256.patch.07b6c56d78ce@nixpkgs.nixlore.dev>
References: <425256@nixpkgs.nixlore.dev> <425256.patch.07b6c56d78ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425256#discussion_r2250124466
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,232 @@
> [...]
> +  fullVersion = "1.0.223-unstable-2025-05-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "Eugeny";
> +    repo = "tabby";
> +    rev = "406e9e1";
> +    hash = "sha256-IMrRak6u7LRcvp2Ve2AOreNDPJM0kofMp53sKaobqO4=";
> +    leaveDotGit = true;

Btw, what do you need .git for? Without cleaning .git up in the src's `postBuild` hook, the repo will be impure and thus unfit as a FOD
