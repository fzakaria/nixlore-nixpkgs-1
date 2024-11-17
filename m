From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teal-language-server: dev-1 -> 0.0.5.1
Date: Sun, 17 Nov 2024 22:17:17 +0000
Message-ID: <356677.rc1845673593@nixpkgs.nixlore.dev>
In-Reply-To: <356677.patch.3dc8daa6e116@nixpkgs.nixlore.dev>
References: <356677@nixpkgs.nixlore.dev> <356677.patch.3dc8daa6e116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356677#discussion_r1845673593
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2443,6 +2443,31 @@ buildLuarocksPackage {
> [...]
> +  knownRockspec = (fetchurl {
> +    url    = "mirror://luarocks/lusc_luv-4.0.1-1.rockspec";
> +    sha256 = "1bgk481ljfy8q7r3w9z1x5ix0dm6v444c7mf9nahlpyrz9skxakp";
> +  }).outPath;
> +  src = fetchFromGitHub {
> +    owner = "svermeulen";
> +    repo = "lusc_luv";
> +    rev = "main";

The `main` branch will eventually point to a different commit, the hash would be wrong and the build will break. For reproducibility you should use a tag
