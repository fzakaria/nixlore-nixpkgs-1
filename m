From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensordict: disable flaky test on aarch64-linux
Date: Sun, 09 Jun 2024 15:08:06 +0000
Message-ID: <318508.rc1632320432@nixpkgs.nixlore.dev>
In-Reply-To: <318508.patch.c49c31fc90c9@nixpkgs.nixlore.dev>
References: <318508@nixpkgs.nixlore.dev> <318508.patch.c49c31fc90c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318508#discussion_r1632320432
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
> @@ -57,22 +57,25 @@ buildPythonPackage rec {
>    disabledTests =
>      # Hangs forever
>      [ "test_copy_onto" ]
> -    # RuntimeError: internal error
>      ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
> +    # RuntimeError: internal error
>        "test_add_scale_sequence"

Nit: indent is off
