From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kolla: init at 18.1.0
Date: Tue, 06 Aug 2024 13:55:38 +0000
Message-ID: <332693.rc1705588447@nixpkgs.nixlore.dev>
In-Reply-To: <332693.rc1705382791@nixpkgs.nixlore.dev>
References: <332693@nixpkgs.nixlore.dev> <332693.rc1705382791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332693#discussion_r1705588447
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  pyproject = true;
> +
> +  src = fetchgit {
> +    url = "https://opendev.org/openstack/kolla";
> +    hash = "sha256-jLD6ILihymQlWkkpGYC4OX8BKLpQurAK6Y5Xpju+QAI=";
> +    rev = version;
> +  };

Unfortunately, their Gitea is somewhat broken:
```
--2024-08-06 15:29:45--  https://opendev.org/openstack/kolla/archive/18.1.0.tar.gz
Resolving opendev.org (opendev.org)... 38.108.68.66
Connecting to opendev.org (opendev.org)|38.108.68.66|:443... connected.
HTTP request sent, awaiting response... No data received.
```

There's also an automated mirror on Github. Do you prefer that or should we stick with `fetchgit` from the authoritative source?
