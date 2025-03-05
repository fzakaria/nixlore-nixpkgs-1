From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix build on Apple Silicon
Date: Wed, 05 Mar 2025 16:35:49 +0000
Message-ID: <387163.rc1981779401@nixpkgs.nixlore.dev>
In-Reply-To: <387163.rc1981199945@nixpkgs.nixlore.dev>
References: <387163@nixpkgs.nixlore.dev> <387163.rc1981199945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387163#discussion_r1981779401
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -47,6 +47,7 @@ let
>    targetPrefix = lib.optionalString (
>      stdenv.targetPlatform != stdenv.hostPlatform
>    ) "${stdenv.targetPlatform.config}-";
> +  isAppleSilicon = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

fixed
