From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] moonlight-qt: 5.0.1 -> 6.0.1, and other enhancements
Date: Fri, 05 Jul 2024 01:46:30 +0000
Message-ID: <319743.rc1666150745@nixpkgs.nixlore.dev>
In-Reply-To: <319743.rc1639478743@nixpkgs.nixlore.dev>
References: <319743@nixpkgs.nixlore.dev> <319743.rc1639478743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319743#discussion_r1666150745
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
> @@ -0,0 +1,112 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  darwin,
> +  overrideSDK,
> +  libsForQt5,

@cgutman I was wondering why the problem exists on darwin but not linux, thanks for the explanation.

The fix/workaround is to disable `qtquickcompiler` qmake flag.

I've made a PR for qt6 with this patch https://github.com/NixOS/nixpkgs/pull/324703.
