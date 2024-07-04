From: "cgutman" <cgutman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] moonlight-qt: 5.0.1 -> 6.0.1, and other enhancements
Date: Thu, 04 Jul 2024 20:59:35 +0000
Message-ID: <319743.rc1666060907@nixpkgs.nixlore.dev>
In-Reply-To: <319743.rc1639478743@nixpkgs.nixlore.dev>
References: <319743@nixpkgs.nixlore.dev> <319743.rc1639478743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319743#discussion_r1666060907
X-GitHub-Login: cgutman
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

If you mean moonlight-qt upstream, we're not really doing anything special other than asking for precompiled QML files using the documented `CONFIG` option. https://github.com/moonlight-stream/moonlight-qt/blob/17a25484805ef927ad7c1b2906f885ee26eda928/app/app.pro#L13-L20

However, the QML precompilation is probably undesirable in the case of `CONFIG+=disable-prebuilts` since that is asking explicitly for Moonlight _not_ to internally bundle all of our dependencies. Using precompiled QML without bundling Qt could lead to the precompiled qmlc files being useless if the compile-time Qt version doesn't exactly match the runtime Qt version. I've [checked in a patch](https://github.com/moonlight-stream/moonlight-qt/commit/d73df12367749425b86b72c250bb0fba13ddfd29) to avoid this scenario, which may also allow you to migrate Moonlight to Qt 6 in NixOS.
