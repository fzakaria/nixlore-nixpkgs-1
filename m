From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Tue, 03 Dec 2024 21:59:18 +0000
Message-ID: <360310.rc1868420744@nixpkgs.nixlore.dev>
In-Reply-To: <360310.patch.f3a69bae1ad3@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev> <360310.patch.f3a69bae1ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1868420744
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angr-management/package.nix b/pkgs/by-name/an/angr-management/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "angr";
> +    repo = "angr-management";
> +    rev = "v${version}";
> +    hash = "sha256-sT9Ii9+2Iol1RrmMn7aDo+jWSJ8WUuJb0FaSmo3KLgc=";
> +  };
> +
> +  patches = [ ./relax-deps.patch ];

Please use `pythonRelaxDeps` to deal with constrains and pins. This will make maintenance easier.
