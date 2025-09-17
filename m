From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-snapshotter: init at 0.2.0
Date: Wed, 17 Sep 2025 10:31:08 +0000
Message-ID: <289682.rc2355059805@nixpkgs.nixlore.dev>
In-Reply-To: <289682.patch.f3ea5cfa6ec0@nixpkgs.nixlore.dev>
References: <289682@nixpkgs.nixlore.dev> <289682.patch.f3ea5cfa6ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289682#discussion_r2355059805
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-snapshotter/package.nix b/pkgs/by-name/ni/nix-snapshotter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pdtpartners";
> +    repo = "nix-snapshotter";
> +    rev = "v${version}";
> +    hash = "sha256-hQ2b9Yx8g8okVWGo/iuvY2sR6FWI8iKp74m4gdXeueI=";
> +  };
> +
> +  nix-snapshotter-lib = callPackage "${src}/package.nix" {};

This is IFD, which is not allowed in Nixpkgs. It was not caught, because it is only exposed as a passthru of a derivation.

@emilazy WDYT about this?

(This came up in https://github.com/NixOS/nixpkgs/pull/435744#issuecomment-3300217504, because the upstream `package.nix` file needs `globset`, which was added upstream in https://github.com/pdtpartners/nix-snapshotter/commit/c738f1a16a8612dfc474a4424bacff7e89369ca3, but is not packaged in Nixpkgs)
