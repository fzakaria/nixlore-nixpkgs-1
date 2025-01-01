From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: init
Date: Wed, 01 Jan 2025 20:35:01 +0000
Message-ID: <369415.rc1900457558@nixpkgs.nixlore.dev>
In-Reply-To: <369415.rc1899618460@nixpkgs.nixlore.dev>
References: <369415@nixpkgs.nixlore.dev> <369415.rc1899618460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369415#discussion_r1900457558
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

yes this is because path interpolation is only available in more recent versions of nix.
