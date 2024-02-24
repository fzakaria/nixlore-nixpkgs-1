From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Sat, 24 Feb 2024 08:39:10 +0000
Message-ID: <289748.rc1501371360@nixpkgs.nixlore.dev>
In-Reply-To: <289748.rc1494451135@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev> <289748.rc1494451135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#discussion_r1501371360
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -95,13 +91,13 @@ stdenv.mkDerivation rec {
> [...]
>        tests/integration-test.py \
>        tests/unittest_inspector.py
> +
> +    patchShebangs --host \
> +      src/powerprofilesctl
>    '';
>  
>    postCheck = ''

Duh! Sorry about that.

You're absolutely right.

--------------------------------------------------

Let's remove that and properly fix it (w/ tests) in a cross setup if we can. WDYT?
