From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 10:50:27 +0000
Message-ID: <403591.rc2077354757@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2077354757
X-GitHub-Login: jtojnar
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

I think taking `extensions: list[Dict[str, Any]], versions_to_merge: list[str]` as an argument and doing the IO and passing globals in main might be cleaner and also allow testing the function in tests/python console.
