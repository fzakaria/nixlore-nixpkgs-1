From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: auto-update
Date: Tue, 03 Dec 2024 14:18:13 +0000
Message-ID: <361400.rc1867807303@nixpkgs.nixlore.dev>
In-Reply-To: <361400.patch.8292dad52850@nixpkgs.nixlore.dev>
References: <361400@nixpkgs.nixlore.dev> <361400.patch.8292dad52850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361400#discussion_r1867807303
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -248,7 +259,15 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
>                  # We reached past the last page and are done now
>                  break
>              else:
> -                raise
> +                if retries < 3:

Might be cleaner to switch to `requests` and then using [`Retry`](https://requests.readthedocs.io/en/latest/user/advanced/#example-automatic-retries), rather than adding yet more concerns to the loop.
