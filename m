From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Wed, 26 Jun 2024 22:43:32 +0000
Message-ID: <272380.rc1655598798@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428612344@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428612344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1655598798
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/fetch-deps.nix b/pkgs/build-support/gradle/fetch-deps.nix
> @@ -0,0 +1,32 @@
> +{ mitm-cache
> +, lib
> +}:
> +
> +{ data, pname ? throw "Please pass pname to fetchDeps", name ? "${pname}-deps", ... } @ attrs:

pname is meant to be optional here, if pname isn't passed, name must be set instead
