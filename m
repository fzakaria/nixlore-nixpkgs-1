From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 08:06:21 +0000
Message-ID: <403591.rc2077047206@nixpkgs.nixlore.dev>
In-Reply-To: <403591.rc2077027607@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.rc2077027607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2077047206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -209,13 +206,6 @@ def process_extension(extension: Dict[str, Any]) -> Optional[Dict[str, Any]]:
>      # Fetch a human-readable name for the package.
>      (pname, _pname_id) = pname_from_url(extension["link"])
>  
> -    for shell_version in shell_version_map.keys():
> -        if pname in package_name_registry[shell_version]:
> -            logging.warning(f"Package name '{pname}' for GNOME '{shell_version}' is colliding.")

Actually, reading a bit more, we might have two different collision checking mechanisms – intra-version here, and inter-(merged)-version below. But it does not seem like the former was being resolved in `collisions.json` in the prior state either.
