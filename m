From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Thu, 23 May 2024 11:58:23 +0000
Message-ID: <269042.rc1611567912@nixpkgs.nixlore.dev>
In-Reply-To: <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev> <269042.patch.f6bed958b88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#discussion_r1611567912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mesonlsp/package.nix b/pkgs/by-name/me/mesonlsp/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +      --replace-fail '"svn"' '"${lib.getExe subversion}"'
> +
> +    substituteInPlace src/libwrap/wrap.cpp \
> +      --replace-fail '"git"' '"${lib.getExe git}"' \
> +      --replace-fail '"patch"' '"${lib.getExe patch}"'
> +
> +    substituteInPlace tests/libutils/processtest.cpp \
> +      --replace-fail '"pkg-config"' '"${lib.getExe pkg-config}"'

We should probably just take svn, hg and git from path to not bloat the closure of the package with unnecessary things.
