From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: auto-update
Date: Tue, 03 Dec 2024 14:15:53 +0000
Message-ID: <361400.rc1867803439@nixpkgs.nixlore.dev>
In-Reply-To: <361400.patch.8292dad52850@nixpkgs.nixlore.dev>
References: <361400@nixpkgs.nixlore.dev> <361400.patch.8292dad52850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361400#discussion_r1867803439
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -222,14 +231,16 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
> [...]
> +    retries = 0
>      extensions = []
>      while True:
> -        page += 1
>          logging.info("Scraping page " + str(page))
>          try:
> +            url = f"https://extensions.gnome.org/extension-query/?n_per_page=25&page={page}"
> +            print(url)

Forgotten debug print?
