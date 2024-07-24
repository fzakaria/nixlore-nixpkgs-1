From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 24 Jul 2024 14:45:31 +0000
Message-ID: <318226.rc1689954166@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689954166
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

> If we set it in a hook like I proposed in https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1689604322 then it’d work properly for nix develop derivation debugging too.

That actually sounds convincing. If the goal is to just fix cross-compilation of cmake projects in Nixpkgs, the patch + env variable are the "smaller" and cheaper change than overhauling the search paths.

From the point of view of long term maintenance, I think the blanket `addSearchPath CMAKE_PREFIX_PATH` is maybe something we do want to get rid of, since it has so many side-effects. To reiterate, I didn't realize up until now that it's used for anything other than `find_package()`
