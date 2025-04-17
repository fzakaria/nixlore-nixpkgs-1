From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.wandb: 0.19.8 -> 0.19.10
Date: Thu, 17 Apr 2025 19:12:22 +0000
Message-ID: <398221.rc2049509623@nixpkgs.nixlore.dev>
In-Reply-To: <398221.patch.04b88953a025@nixpkgs.nixlore.dev>
References: <398221@nixpkgs.nixlore.dev> <398221.patch.04b88953a025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398221#discussion_r2049509623
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -137,6 +138,18 @@ let
> [...]
> +          # gpu sampling crashes in the sandbox
> +          "TestSystemMonitor_BasicStateTransitions"
> +          "TestSystemMonitor_RepeatedCalls"
> +          "TestSystemMonitor_UnexpectedTransitions"
> +          "TestSystemMonitor_FullCycle"
> +        ];
> +      in
> +      [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];

Does `buildGoModule` not have an attribute analogous to `buildPythonPackage`'s `disabledTests`?
