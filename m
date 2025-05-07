From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 10:50:50 +0000
Message-ID: <403591.rc2077355269@nixpkgs.nixlore.dev>
In-Reply-To: <403591.rc2077354757@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.rc2077354757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2077355269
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

In the future, this will allow us to add something like:

```python
class FindCollisions(unittest.TestCase):
    def no_collision(self):
        self.assertEqual(
            {},
            find_collisions(
                extensions=[
                    {
                        "name": "removable-drive-menu",
                        "uuid": "drive-menu@gnome-shell-extensions.gcampax.github.com",
                        "shell_version_map": {"38": {}, "40": {}, "41": {}, "42": {}, "43": {}, "44": {}, "45": {}, "46": {}, "47": {}},
                    },
                ],
                versions_to_merge=["46", "47", "48"],
            ),
        )

    def collision(self):
        self.assertEqual(
            {
                "system-monitor": "system-monitor": [
                    "System_Monitor@bghome.gmail.com",
                    "system-monitor@gnome-shell-extensions.gcampax.github.com",
                ],
            },
            find_collisions(
                extensions=[
                    {
                        "name": "system-monitor",
                        "uuid": "system-monitor@gnome-shell-extensions.gcampax.github.com",
                        "shell_version_map": {"46": {}, "47": {}, "48": {}},
                    },
                    {
                        "name": "system-monitor",
                        "uuid": "System_Monitor@bghome.gmail.com",
                        "shell_version_map": {"38": {}, "40": {}, "41": {}, "42": {}, "43": {}, "44": {}, "45": {}, "46": {}, "47": {}},
                    },
                ],
                versions_to_merge=["46", "47", "48"],
            ),
        )

```

Then the tests can be run using `python3 -m unittest pkgs/desktops/gnome/extensions/update-extensions.py`
