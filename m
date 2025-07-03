From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{pyobjc-core,pyobjc-framework-Cocoa}: 11.0 -> 11.1
Date: Thu, 03 Jul 2025 13:40:19 +0000
Message-ID: <421831.rc2182828776@nixpkgs.nixlore.dev>
In-Reply-To: <421831.rc2181397208@nixpkgs.nixlore.dev>
References: <421831@nixpkgs.nixlore.dev> <421831.rc2181397208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421831#discussion_r2182828776
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
> @@ -26,18 +27,23 @@ buildPythonPackage rec {
>    buildInputs = [
>      darwin.libffi
>      darwin.DarwinTools
> +    xcbuild

I aligned it with `darwin.DarwinTools`, but with no particular idea.

Now I've searched through [the manual](https://nixos.org/manual/nixpkgs/stable/) with `darwin.DarwinTools`. Let me ask:

1. We only need `nativeBuildInputs` for `xcbuild`, because `setup.py` is not used at runtime. Is this correct?
2. Should we remove `darwin.DarwinTools` from `buildInputs`, since `sw_vers` is only used in `setup.py`?
