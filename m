From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 10:40:29 +0000
Message-ID: <318226.rc1692875910@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1690308644@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1690308644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692875910
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff b/pkgs/by-name/cm/cmake/000-nixpkgs-disable-bin-prefix.diff
> @@ -0,0 +1,36 @@
> +diff --git a/Source/cmSearchPath.cxx b/Source/cmSearchPath.cxx

Regarding upstreaming, I get a sense that maybe cmake should need separate `CMAKE_PREFIX_PATH_HOST` and `CMAKE_PREFIX_PATH_BUILD`, with the logic that `CMAKE_PREFIX_PATH` is appended to both
