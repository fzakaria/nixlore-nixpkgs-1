From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 09:51:33 +0000
Message-ID: <318226.rc1692799787@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692799787
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

so it seems that when meson uses cmake to find dependencies it doesn't pass through the environment and calls cmake with ` -DCMAKE_PREFIX_PATH=/nix/store/6ibnp3wdspc36lgyrayajd4hnqipf9xy-meson-1.4.0;...` which is just passing in the CMAKE_PREFIX_PATH it got from the env, but converting the colons to semi-colons. so that's a problem as `NIXPKGS_CMAKE_PREFIX_PATH` is not propagated so the dependency is not found.

found this when building `wf-touch`
