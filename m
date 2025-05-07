From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 10:29:35 +0000
Message-ID: <403591.rc2077324228@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2077324228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -282,19 +270,21 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
> [...]
>          if processed_extension:
>              processed_extensions.append(processed_extension)
>              logging.debug(f"Processed {num + 1} / {len(raw_extensions)}")
>  
> +    return processed_extensions
> +
> +
> +def serialize_extensions(processed_extensions: List[Dict[str, Any]]):

This should have `-> None` return value annotation for it to be type checked.
