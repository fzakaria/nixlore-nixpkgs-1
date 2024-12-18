From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.34.0 -> 0.35.3
Date: Wed, 18 Dec 2024 13:23:35 +0000
Message-ID: <356864.rc1890232935@nixpkgs.nixlore.dev>
In-Reply-To: <356864.rc1890217586@nixpkgs.nixlore.dev>
References: <356864@nixpkgs.nixlore.dev> <356864.rc1890217586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356864#discussion_r1890232935
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbound/package-common.nix b/pkgs/by-name/up/upbound/package-common.nix
> @@ -0,0 +1,81 @@
> +{
> +  system ? builtins.currentSystem,

I don't think we should have a `system` argument like this. This should be solely tied to `stdenv.hostPlatform.system`. If "cross" builds are needed (i.e. building this package for aarch64-linux on a x86_64-linux) you can use `pkgsCross.${system}.${pkg}`.
