From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 01:17:39 +0000
Message-ID: <417435.rc2170430310@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2170430310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    "-DOTBR_TELEMETRY_DATA_API=ON"
> +    "-DOTBR_DBUS=ON"
> +    "-DOTBR_POWER_CALIBRATION=ON"
> +    "-DOTBR_LINK_METRICS_TELEMETRY=ON"
> +    "-DOTBR_FEATURE_FLAGS=ON"
> +    "-DGTest_DIR=${gtest.dev}/lib/cmake/GTest"
> +
> +  ];

Does it make sense to sort this list? What about the commented options?

It would probably be helpful if we created a `lib.cmakeEnable`  that, given an option name and a boolean, renders the cmake flag, similar to `lib.cmakeBool`.
