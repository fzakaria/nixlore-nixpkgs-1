From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] python311Packages.jq: 1.5.0 -> 1.6.0, clean up, skip failing test
Date: Thu, 01 Feb 2024 17:58:20 +0000
Message-ID: <285321.rc1474884809@nixpkgs.nixlore.dev>
In-Reply-To: <285321.patch.64f76849c1ad@nixpkgs.nixlore.dev>
References: <285321@nixpkgs.nixlore.dev> <285321.patch.64f76849c1ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285321#discussion_r1474884809
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jq/default.nix b/pkgs/development/python-modules/jq/default.nix
> @@ -19,25 +19,18 @@ buildPythonPackage rec {
> [...]
> -    ./jq-py-setup.patch
> -    (fetchpatch {
> -      url = "https://github.com/mwilliamson/jq.py/commit/805705dde4beb9db9a1743663d415198fb02eb1a.patch";
> -      includes = [ "tests/*" ];
> -      hash = "sha256-AgdpwmtOTeJ4nSbM6IknKaIVqqtWkpxTTtblXjlbWeA=";
> -    })
> -  ];
> +  env.JQPY_USE_SYSTEM_LIBS = 1;

Nice!
