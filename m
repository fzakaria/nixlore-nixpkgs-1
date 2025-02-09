From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Sun, 09 Feb 2025 21:42:49 +0000
Message-ID: <379881.rc1948246400@nixpkgs.nixlore.dev>
In-Reply-To: <379881.rc1948246170@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev> <379881.rc1948246170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#discussion_r1948246400
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
> @@ -12,33 +12,73 @@
> [...]
> +        hash = "sha256-lM+2lLvfDHnxLl+OgZ6R8Y4Z6JfA9AiDqboT1mbxmao=";
> +      })
> +    ];
> +
> +    # Remove bazel specific build file to make way for build directory
> +    # This is a problem on Darwin because of case-insensitive filesystem
> +    preBuild =
> +      (lib.optionalString (stdenv.isDarwin) ''

Fixed
