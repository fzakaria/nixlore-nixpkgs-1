From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: support aarch64-darwin as a hostPlatform
Date: Sun, 28 Jul 2024 23:08:25 +0000
Message-ID: <328712.rc1694355024@nixpkgs.nixlore.dev>
In-Reply-To: <328712.rc1694307477@nixpkgs.nixlore.dev>
References: <328712@nixpkgs.nixlore.dev> <328712.rc1694307477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328712#discussion_r1694355024
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -27,6 +27,7 @@ let
>  in
>  
>  assert pythonSupport -> python3 != null;
> +assert lib.asserts.assertMsg (stdenv.targetPlatform.system != "aarch64-darwin") "GDB does not support aarch64-darwin as a target";

I don't believe so; the code for checking against `platforms` and `badPlatforms` appears to use `hostPlatform`:
https://github.com/NixOS/nixpkgs/blob/40222c1c96c73fdb47070417a5ae34ffb314ad35/pkgs/stdenv/generic/check-meta.nix#L104-L105

Is there a better way to advertise support for a `hostPlatform`, but not a `targetPlatform`?
