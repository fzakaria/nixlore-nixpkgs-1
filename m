From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] triforce-lv2: refactor package; add myself as maintainer
Date: Wed, 25 Jun 2025 17:31:54 +0000
Message-ID: <419729.c3005608184@nixpkgs.nixlore.dev>
In-Reply-To: <419729@nixpkgs.nixlore.dev>
References: <419729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419729#issuecomment-3005608184
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can remove the extra `make` from installPhase (if it's just building the thing twice), but rustPlatform.buildRustPackage (and especially cargoBuildHook) is there for a reason, and it is in a better place to support cross-compilation than switching fully to the Makefile solution.
Also using stdenvNoCC here is misguided since cc might still be the linker (depending on the platform) and it's generally only useful for things which are built locally (because Hydra builders, or anyone mass-building nixpgks already have the stdenv downloaded).
