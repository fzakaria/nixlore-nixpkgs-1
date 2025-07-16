From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-oracle_24: init at 24.0.2
Date: Wed, 16 Jul 2025 16:18:36 +0000
Message-ID: <423224.rc2210896073@nixpkgs.nixlore.dev>
In-Reply-To: <423224.patch.70116444439e@nixpkgs.nixlore.dev>
References: <423224@nixpkgs.nixlore.dev> <423224.patch.70116444439e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423224#discussion_r2210896073
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/default.nix
> @@ -3,8 +3,9 @@
>    stdenv,
>    fetchurl,
>    graalvmPackages,
> +  onnxruntime,

I don't know if this is needed anymore, does `autoPatchelfIgnoreMissingDeps` even notice that this is in the environment? Or will the program fail at some point if it wantred  to use sth from `libonxxruntime.so`?
