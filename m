From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] creek: 0.4.2 -> 0.4.3
Date: Sun, 13 Apr 2025 08:37:30 +0000
Message-ID: <398022.rc2041076095@nixpkgs.nixlore.dev>
In-Reply-To: <398022.patch.1981ba3eabf8@nixpkgs.nixlore.dev>
References: <398022@nixpkgs.nixlore.dev> <398022.patch.1981ba3eabf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398022#discussion_r2041076095
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creek/package.nix b/pkgs/by-name/cr/creek/package.nix
> @@ -12,43 +12,44 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "nmeum";
>      repo = "creek";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-3Q690DEMgPqURTHKzJwH5iVyTLvgYqNpxuwAEV+/Lyw=";
> +    hash = "sha256-5TANQt/VWafm6Lj4dYViiK0IMy/chGr/Gzq0S66HZqI=";
>    };

```suggestion
  depsBuildBuild = [
    pkg-config
  ];
```
This is required for `strictDeps = true` support (#178468).

LGTM otherwise :)
