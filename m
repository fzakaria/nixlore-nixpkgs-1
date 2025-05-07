From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 07:51:44 +0000
Message-ID: <403591.rc2077021466@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2077021466
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -295,54 +283,71 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
> [...]
> -                if pname not in package_name_registry_filtered:
> -                    package_name_registry_filtered[pname] = set()
> -                package_name_registry_filtered[pname].update(uuids)
> -        # Filter out those that are not duplicates
> -        package_name_registry_filtered = {k: v for k, v in package_name_registry_filtered.items() if len(v) > 1}
> -        # Convert set to list
> -        collisions: Dict[PackageName, List[Uuid]] = {k: list(v) for k, v in package_name_registry_filtered.items()}
> +        collisions = find_collisions()

This is a bit hard to review. Maybe split the move to a separate function to a separate commit preceding the `--skip-fetch`
