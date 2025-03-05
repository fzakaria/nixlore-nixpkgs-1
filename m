From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: fix build on Apple Silicon
Date: Wed, 05 Mar 2025 11:20:06 +0000
Message-ID: <387163.rc1981199945@nixpkgs.nixlore.dev>
In-Reply-To: <387163.patch.6447f7152fbf@nixpkgs.nixlore.dev>
References: <387163@nixpkgs.nixlore.dev> <387163.patch.6447f7152fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387163#discussion_r1981199945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -47,6 +47,7 @@ let
>    targetPrefix = lib.optionalString (
>      stdenv.targetPlatform != stdenv.hostPlatform
>    ) "${stdenv.targetPlatform.config}-";
> +  isAppleSilicon = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;

Please inline this, so that it is easier to adjust the condition in the future
