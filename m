From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Wed, 07 May 2025 07:27:49 +0000
Message-ID: <403591.rc2076982222@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2076982222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -281,10 +272,7 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
>      extensions.sort(key=itemgetter("pk"))
>      return extensions
>  
> -
> -if __name__ == "__main__":
> -    logging.basicConfig(level=logging.DEBUG)
> -
> +def fetch_extensions():

As per `nix run nixpkgs#mypy pkgs/desktops/gnome/extensions/update-extensions.py`:

> note: By default the bodies of untyped functions are not checked, consider using --check-untyped-defs  [annotation-unchecked]

```suggestion
def fetch_extensions() -> List[Dict[str, Any]]:
```

While mypy already fails, we can not make it worse.
