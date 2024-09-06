From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Clean up cross bootstrapping, take 2
Date: Fri, 06 Sep 2024 14:20:13 +0000
Message-ID: <321525.rc1747207355@nixpkgs.nixlore.dev>
In-Reply-To: <321525.rc1744811708@nixpkgs.nixlore.dev>
References: <321525@nixpkgs.nixlore.dev> <321525.rc1744811708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321525#discussion_r1747207355
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -41,25 +41,44 @@ in lib.init bootStages ++ [
> [...]
> +      hasCC = false;
> +
> +      extraNativeBuildInputs = old.extraNativeBuildInputs
> +        ++ lib.optionals
> +             (hostPlatform.isLinux && !buildPlatform.isLinux)
> +             [ buildPackages.patchelf ]
> +        ++ lib.optional
> +             (let f = p: !p.isx86 || builtins.elem p.libc [ "musl" "wasilibc" "relibc" ] || p.isiOS || p.isGenode;

(it was pulled from below)
