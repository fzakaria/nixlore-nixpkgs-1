From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _7-segment-font: init at 3.0-unstable-2025-06-03
Date: Sat, 03 May 2025 23:29:42 +0000
Message-ID: <403915.rc2072483882@nixpkgs.nixlore.dev>
In-Reply-To: <403915.patch.45422b8ec1d2@nixpkgs.nixlore.dev>
References: <403915@nixpkgs.nixlore.dev> <403915.patch.45422b8ec1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403915#discussion_r2072483882
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_7/_7-segment-font/package.nix b/pkgs/by-name/_7/_7-segment-font/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0-unstable-2025-02-09";
> +
> +  src = fetchurl {
> +    url = "https://web.archive.org/web/20250209170057/https://torinak.com/font/7segment.ttf";
> +    hash = "sha256-8OnWHYNahx7meaJ1LuZNmQKGj/606x9yF/CDdfOrjjE=";
> +  };
> +
> +  phases = [ "installPhase" ];

This is deprecated, and shouldn't have to set it manually
```suggestion
  dontUnpack = true;
  dontBuild = true;
```
