From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpls: 0.1.14 -> 0.1.15
Date: Fri, 25 Oct 2024 22:36:21 +0000
Message-ID: <349717.rc1817426238@nixpkgs.nixlore.dev>
In-Reply-To: <349717.patch.0b7768a68c75@nixpkgs.nixlore.dev>
References: <349717@nixpkgs.nixlore.dev> <349717.patch.0b7768a68c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349717#discussion_r1817426238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls-bin/update.py b/pkgs/by-name/st/starpls-bin/update.py
> @@ -0,0 +1,50 @@
> [...]
> +    }
> +
> +    for k, v in platforms.items():
> +        url = "https://github.com/withered-magic/starpls/releases/download/v{}/starpls-{}".format(
> +            version, v
> +        )
> +
> +        h = hashlib.sha256()

the nix sha256 hash is not pure sha256. For archives this might be true but not for directories.
