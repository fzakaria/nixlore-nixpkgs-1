From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.158.1 -> 0.158.2
Date: Thu, 24 Oct 2024 20:29:11 +0000
Message-ID: <350993.rc1815659058@nixpkgs.nixlore.dev>
In-Reply-To: <350993.patch.264d77eb7927@nixpkgs.nixlore.dev>
References: <350993@nixpkgs.nixlore.dev> <350993.patch.264d77eb7927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350993#discussion_r1815659058
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -86,13 +86,13 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "zed-industries";
>      repo = "zed";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-X5FlNjAYG5W+RTdmyZHF1KYHxdwJGwk/qpOgj0JVD/c=";
> +    hash = "sha256-1mNJ3uL5/Sxwiiq2fO+yE9SHiM/5FQWmnNgOEMWpU9s=";
>      fetchSubmodules = true;

We already removed `fetchSubmodules` in the darwin fix (which currently resides in staging-next), maybe just remove it in this PR as well as it caused merged conflicts (and confusion) when the update to 0.158.1 was merged. Zed does not have submodules in its repository anymore.
