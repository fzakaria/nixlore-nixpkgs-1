From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Wed, 04 Sep 2024 15:14:51 +0000
Message-ID: <338373.rc1743987804@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1743673632@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1743673632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1743987804
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      pykeepass
> +      rpyc
> +      python-daemon
> +    ];
> +  };
> +in
> +python3.pkgs.buildPythonPackage rec {
> +  inherit pname version;

Removed `rec` in 6658d18c3762fc3fea7c2a7543771a89699e6d99. Did a quick search, and it looks like `let...in` is preferred over `rec` (https://nix.dev/guides/best-practices#recursive-attribute-set-rec).
