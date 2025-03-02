From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.llm-claude-3: init at v0.4
Date: Sun, 02 Mar 2025 18:07:39 +0000
Message-ID: <327800.rc1976683897@nixpkgs.nixlore.dev>
In-Reply-To: <327800.rc1681499697@nixpkgs.nixlore.dev>
References: <327800@nixpkgs.nixlore.dev> <327800.rc1681499697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1976683897
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-claude-3/default.nix b/pkgs/development/python-modules/llm-claude-3/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    owner = "simonw";
> +    repo = "llm-claude-3";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-5qF5BK319PNzB4XsLdYvtyq/SxBDdHJ9IoKWEnvNRp4=";
> +  };
> +
> +  build-system = [ setuptools ];
> +  buildInputs = [ llm ];

I don't get how adding `llm` to `buildInputs` achieves anything if it is not used for linking.
If `llm` is a runtime executable dependency, then its path can for example be patched in the plugins' source code.
