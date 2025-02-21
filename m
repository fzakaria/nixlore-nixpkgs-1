From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: use Path.resolve() instead of readlink()
Date: Fri, 21 Feb 2025 22:28:34 +0000
Message-ID: <384060.rc1966278810@nixpkgs.nixlore.dev>
In-Reply-To: <384060.patch.891215038838@nixpkgs.nixlore.dev>
References: <384060@nixpkgs.nixlore.dev> <384060.patch.891215038838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384060#discussion_r1966278810
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/models.py
> @@ -141,7 +141,7 @@ def get_hostname() -> str | None:
>                  if default_path.exists():
>                      # It can be a symlink to the actual flake.
>                      if default_path.is_symlink():

By the way, I think this check is useless, maybe I can simplify this.
