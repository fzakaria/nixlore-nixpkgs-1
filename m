From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge-gui: patch source to support Qt 6.8
Date: Sat, 26 Oct 2024 13:14:39 +0000
Message-ID: <350283.rc1817849922@nixpkgs.nixlore.dev>
In-Reply-To: <350283.rc1817425497@nixpkgs.nixlore.dev>
References: <350283@nixpkgs.nixlore.dev> <350283.rc1817425497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350283#discussion_r1817849922
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-bridge-gui/package.nix b/pkgs/by-name/pr/protonmail-bridge-gui/package.nix
> @@ -60,6 +60,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    /import QtQuick.Controls/ {
> +      n
> +      /import QtQuick.Controls.impl/! {
> +        i import QtQuick.Controls.impl
> +      }
> +    }' {} +
> +    # fix "Cannot override FINAL property"
> +    find . -name '*.qml' -type f -exec sed -i 's/\bpopupType\b/protonPopupType/g' {} +

I thought it would be "easier" (less work for me after each upstream update) to maintain a `sed` script than a big patch affecting dozens of files (that I would generate after running these commands on the new upstream source anyway).

I want to follow best practices though and would be happy to defer to your experience in the matter! I came across this [thread in the forum](https://discourse.nixos.org/t/when-to-use-substituteinplace-functions-vs-a-patch/11073/12) and this [blog post](https://drakerossman.com/blog/how-to-patch-a-package-source-on-nixos) that suggest it's better to use [`substituteInPlace`](https://nixos.org/manual/nixpkgs/unstable/#fun-substituteInPlace) instead of `sed`, and Mic92's observation that
> A patch file usually has the advantage that it fails loudly when it no longer applies.

Let me have a think about the best way forward. If you have any other links re: best practices for this I'll read and consider them, as what I decide to do should be consistently applied across the derivation's entire `postPatch` section.
