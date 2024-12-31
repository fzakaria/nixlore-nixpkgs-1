From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Tue, 31 Dec 2024 19:30:10 +0000
Message-ID: <369415.rc1900243969@nixpkgs.nixlore.dev>
In-Reply-To: <369415.rc1899618460@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.rc1899618460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900243969
X-GitHub-Login: phanirithvij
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

I did it, but this doesn't allow using `nix-shell maintainers/scripts/update.nix --argstr skip-prompt true --argstr path dprint-plugins` to update all packages at once parallelly.

but there is `./update-plugins.py` which does update all of them. sequentially
