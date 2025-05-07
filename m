From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 07:40:52 +0000
Message-ID: <403591.rc2077002804@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2077002804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -295,54 +283,71 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
> [...]
> +    for extension in extensions:
> +        pname = extension["pname"]
> +        uuid = extension["uuid"]
> +        for shell_version in major_versions:
> +            if shell_version in extension["shell_version_map"]:
> +                if pname not in collisions:
> +                    collisions[pname] = set()
> +                collisions[pname].add(uuid)

This can be simplified further:

```suggestion
                collisions.setdefault(pname, set()).add(uuid)
```
