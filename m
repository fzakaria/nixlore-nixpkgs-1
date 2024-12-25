From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goshs: init at 1.0.2
Date: Wed, 25 Dec 2024 08:29:45 +0000
Message-ID: <366872.rc1897199764@nixpkgs.nixlore.dev>
In-Reply-To: <366872.rc1894934732@nixpkgs.nixlore.dev>
References: <366872@nixpkgs.nixlore.dev> <366872.rc1894934732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366872#discussion_r1897199764
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "goshs";
> +    tag = "v${version}";
> +    hash = "sha256-J74nUH3iBYDytXCswIexvShG5+zJEDX19saJ3ftLYhI=";
> +  };
> +
> +  vendorHash = "sha256-6UaKh2UUyGqOriAaMhiEFr20R4W/ZWxQXtXnm/BVHOc=";
> +
> +  ldflags = [

These two flags disable symbol generation and DWARF generation respectively and are AFAICT fairly standard for release-build Go packages. No need to strip them out later if we never generate them to begin with
