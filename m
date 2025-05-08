From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Thu, 08 May 2025 05:14:58 +0000
Message-ID: <403591.rc2078899169@nixpkgs.nixlore.dev>
In-Reply-To: <403591.rc2077354757@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.rc2077354757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2078899169
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -306,43 +299,57 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
> [...]
> -        f"Done. Writing results to extensions.json ({len(processed_extensions)} extensions in total)"
> -    )
> +
> +def find_collisions() -> Dict[PackageName, List[Uuid]]:
> +    """
> +    Finds name collisions for the `major_versions`
> +    """
> +    with open(updater_dir_path / "extensions.json", "r") as f:

Done in [`b642b9d` (#403591)](https://github.com/NixOS/nixpkgs/pull/403591/commits/b642b9d307f928e60dce0e57284011235ab04710), with type name changes (https://docs.python.org/3/whatsnew/3.9.html#type-hinting-generics-in-standard-collections)
