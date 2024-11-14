From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsysmon: remove procps dep and dynamically link spdlog
Date: Thu, 14 Nov 2024 07:30:04 +0000
Message-ID: <343608.rc1841693773@nixpkgs.nixlore.dev>
In-Reply-To: <343608.patch.ed0c00f8abc1@nixpkgs.nixlore.dev>
References: <343608@nixpkgs.nixlore.dev> <343608.patch.ed0c00f8abc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343608#discussion_r1841693773
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/wsysmon/package.nix b/pkgs/by-name/ws/wsysmon/package.nix
> @@ -18,17 +19,12 @@ stdenv.mkDerivation rec {
> [...]
> -    (substituteAll {
> -      src = ./dependencies.patch;
> -      spdlog_src = spdlog.src;
> -    })
> -    # Add an installPhase
> -    ./install.patch
> +    # Dynamically link spdlog, remove dependency on procps, add an installPhase
> +    ./fix-deps-and-add-install.patch

I think it's better to use fetchpatch right? Or is this different from the upstream commit
