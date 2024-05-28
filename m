From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: count naming collisions only for the last three shell versions
Date: Tue, 28 May 2024 15:46:14 +0000
Message-ID: <314893.rc1617537331@nixpkgs.nixlore.dev>
In-Reply-To: <314893.rc1616766750@nixpkgs.nixlore.dev>
References: <314893@nixpkgs.nixlore.dev> <314893.rc1616766750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314893#discussion_r1617537331
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -302,15 +302,21 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
>          json.load(out)
>  
>      with open(updater_dir_path / "collisions.json", "w") as out:
> +        # Find the name collisions only for the last 3 shell versions
> +        last_3_versions = sorted(supported_versions.keys(), reverse=True)[:3]

> Note that these will be sorted lexicographically.

Done. Thank you
