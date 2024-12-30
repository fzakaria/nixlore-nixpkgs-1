From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Mon, 30 Dec 2024 15:29:57 +0000
Message-ID: <369415.rc1899622544@nixpkgs.nixlore.dev>
In-Reply-To: <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.patch.c772c5333bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1899622544
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -0,0 +1,41 @@
> [...]
> +                "url": e["url"],
> +                "hash": nix_prefetch_url(e["url"]),
> +            }
> +        json.dump(result, f, indent=2)
> +        f.write("\n")
> +
> +
> +update_plugins()

One thing I'm not sure of is if the update framework is able to call this file. It might have to be attached as an passthru.updateScript to each plugin.
