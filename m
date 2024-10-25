From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge-gui: patch source to support Qt 6.8
Date: Fri, 25 Oct 2024 22:34:26 +0000
Message-ID: <350283.rc1817425497@nixpkgs.nixlore.dev>
In-Reply-To: <350283.patch.f78bd97f4c57@nixpkgs.nixlore.dev>
References: <350283@nixpkgs.nixlore.dev> <350283.patch.f78bd97f4c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350283#discussion_r1817425497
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

Wouldn't it be easier to maintain a patch?
