From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 19:55:11 +0000
Message-ID: <318226.rc1690351755@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1690308644@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1690308644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1690351755
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff
> @@ -0,0 +1,36 @@
> +diff --git a/Source/cmSearchPath.cxx b/Source/cmSearchPath.cxx

to upstream would want to remove env var and use a command line argument to enable/disable i think. then need an argument why users other than nixpkgs would want this. the patch as is i think works well for our purposes as it is minimal and non-intrusive. it might be worth while filing an issue upstream tho as perhaps it causes issues for other cross-compilation frameworks?

there are cmake variables  https://cmake.org/cmake/help/latest/variable/CMAKE_IGNORE_PATH.html#variable:CMAKE_IGNORE_PATH and https://cmake.org/cmake/help/latest/variable/CMAKE_IGNORE_PREFIX_PATH.html#variable:CMAKE_IGNORE_PREFIX_PATH which seem like they'd work but when set they also ignore things in PATH which doesn't work for us.
