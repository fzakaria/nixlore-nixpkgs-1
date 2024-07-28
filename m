From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: support aarch64-darwin as a hostPlatform
Date: Sun, 28 Jul 2024 19:09:21 +0000
Message-ID: <328712.rc1694307477@nixpkgs.nixlore.dev>
In-Reply-To: <328712.patch.2b2bd5438c70@nixpkgs.nixlore.dev>
References: <328712@nixpkgs.nixlore.dev> <328712.patch.2b2bd5438c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328712#discussion_r1694307477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -27,6 +27,7 @@ let
>  in
>  
>  assert pythonSupport -> python3 != null;
> +assert lib.asserts.assertMsg (stdenv.targetPlatform.system != "aarch64-darwin") "GDB does not support aarch64-darwin as a target";

Can't this use meta.badPlatforms?
