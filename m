From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcodes-contrib-drivers: Disable Darwin-specific broken test
Date: Sun, 08 Sep 2024 21:51:07 +0000
Message-ID: <340573.rc1749369698@nixpkgs.nixlore.dev>
In-Reply-To: <340573.rc1749345099@nixpkgs.nixlore.dev>
References: <340573@nixpkgs.nixlore.dev> <340573.rc1749345099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340573#discussion_r1749369698
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
> @@ -12,7 +12,7 @@
>    pytestCheckHook,
>    pytest-mock,
>    pyvisa-sim,
> -  stdenv,
> +  stdenvNoCC,

> I think the intended meaning was “there’s no point to using `stdenvNoCC` rather than `stdenv` because the machinery this package uses already depends on the full `stdenv`”, not that you can omit the argument entirely.

Same intention from https://github.com/NixOS/nixpkgs/pull/340596  btw
