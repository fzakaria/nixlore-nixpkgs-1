From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] ninja: 1.11.1 -> 1.12.1
Date: Sat, 11 May 2024 03:34:27 +0000
Message-ID: <303416.rc1597345845@nixpkgs.nixlore.dev>
In-Reply-To: <303416.rc1597197418@nixpkgs.nixlore.dev>
References: <303416@nixpkgs.nixlore.dev> <303416.rc1597197418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303416#discussion_r1597345845
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -69,6 +69,10 @@ python3.pkgs.buildPythonApplication rec {
>      # Fix cross-compilation of proc-macro (and mesa)
>      # https://github.com/mesonbuild/meson/issues/12973
>      ./0001-Revert-rust-recursively-pull-proc-macro-dependencies.patch
> +
> +    # Fix compilation of Meson using Ninja 1.12

Because fetching the patch directly from https://github.com/mesonbuild/meson/commit/1b9eb6f3134d61c5ea0026ac95d807aab812c414 won't work as it depends on previous commits.

The issue Is exactly with patching file `unittests/baseplatformtests.py`. As you can see in the above discussion.

To ease the patching process, I manually cherry-picked and squashed the changes into a patch.
