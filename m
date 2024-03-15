From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale-ls: init at 0.3.7
Date: Fri, 15 Mar 2024 14:45:37 +0000
Message-ID: <288450.rc1526400949@nixpkgs.nixlore.dev>
In-Reply-To: <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
References: <288450@nixpkgs.nixlore.dev> <288450.patch.96bda55d8111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288450#discussion_r1526400949
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # The following tests are reaching to the network.
> +  checkFlags = [
> +    "--skip=vale::tests"
> +  ];
> +
> +  cargoHash = "sha256-QEU9e8KTAnLD9ykV+C87iVKojX2aEDRwocwvZcxpOU8=";
> +  cargoPatches = [ ./0001-Update-dependencies.patch ];

As of a couple of days ago, [upstream publishes a lockfile](https://github.com/errata-ai/vale-ls/commit/473e16bc88ec48b35e2bd208adc174878c4d5396). Can we take that patch instead, to keep us at parity with upstream?
