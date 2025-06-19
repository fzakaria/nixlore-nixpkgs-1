From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmake: 2.9.9 -> 3.0.0
Date: Thu, 19 Jun 2025 10:36:18 +0000
Message-ID: <418125.rc2156690611@nixpkgs.nixlore.dev>
In-Reply-To: <418125.patch.8d8b56a7c151@nixpkgs.nixlore.dev>
References: <418125@nixpkgs.nixlore.dev> <418125.patch.8d8b56a7c151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418125#discussion_r2156690611
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmake/package.nix b/pkgs/by-name/xm/xmake/package.nix
> @@ -1,28 +1,39 @@
> [...]
> -    url = "https://github.com/xmake-io/xmake/releases/download/v${version}/xmake-v${version}.tar.gz";
> -    hash = "sha256-6SUFuDvJd2KG6ucZ1YvOp/8ld6/hLLXMsnnIHn28cC0=";
> +  version = "3.0.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/xmake-io/xmake.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-JY94DaSZ12pRrcCPxoPaECRA8rMK6/fNNyr/F8Htu8A=";

We need to fetch the source code from the release because it contains submodules and dependencies. That's why we use `fetchurl` before.
