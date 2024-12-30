From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Mon, 30 Dec 2024 15:23:45 +0000
Message-ID: <369415.rc1899618460@nixpkgs.nixlore.dev>
In-Reply-To: <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1899618460
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -0,0 +1,41 @@
> [...]
> +        .decode("utf-8")
> +        .rstrip()
> +    )
> +    return sri
> +
> +
> +def update_plugins():
> +    data = requests.get("https://plugins.dprint.dev/info.json").json()["latest"]

I noticed the JSON file also has interesting data for file extensions and excludes that could be re-used in treefmt-nix.

It's possible to preserve those keys in the passthru argument to fetchurl.
