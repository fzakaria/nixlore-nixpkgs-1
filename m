From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Tue, 25 Jun 2024 18:16:38 +0000
Message-ID: <322396.rc1653319157@nixpkgs.nixlore.dev>
In-Reply-To: <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev> <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#discussion_r1653319157
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "xwayland-satellite";
> +    rev = "v${version}";
> +    hash = "sha256-dwF9nI54a6Fo9XU5s4qmvMXSgCid3YQVGxch00qEMvI=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

Can be simplified as xwayland-satellite does not use git dependencies:
```suggestion
  cargoHash = "<whatever>";
```
