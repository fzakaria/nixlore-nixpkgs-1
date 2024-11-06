From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge-gui: patch source to support Qt 6.8
Date: Wed, 06 Nov 2024 15:33:02 +0000
Message-ID: <350283.rc1831253063@nixpkgs.nixlore.dev>
In-Reply-To: <350283.rc1817425497@nixpkgs.nixlore.dev>
References: <350283@nixpkgs.nixlore.dev> <350283.rc1817425497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350283#discussion_r1831253063
X-GitHub-Login: SuperSandro2000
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

The sed is so complex that when it fails I couldn't fix it. A patch could be applied on the source tree and more easily be fixed there.
