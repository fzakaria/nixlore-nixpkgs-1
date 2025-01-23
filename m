From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pq-cli: init at 1.0.2-unstable-2024-07-15
Date: Thu, 23 Jan 2025 14:10:19 +0000
Message-ID: <374764.rc1927041707@nixpkgs.nixlore.dev>
In-Reply-To: <374764.patch.ee86d16ee2b8@nixpkgs.nixlore.dev>
References: <374764@nixpkgs.nixlore.dev> <374764.patch.ee86d16ee2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374764#discussion_r1927041707
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pq/pq-cli/package.nix b/pkgs/by-name/pq/pq-cli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    urwid-readline
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "urwid-readline"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = unstableGitUpdater { };
```
Relevant ?
Otherwise, you don't need to specify `nix-update-script` as it is the default for all python packages.
