From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] responsively-app: init at 1.15.0
Date: Mon, 16 Dec 2024 07:46:29 +0000
Message-ID: <307444.rc1886319917@nixpkgs.nixlore.dev>
In-Reply-To: <307444.rc1885754895@nixpkgs.nixlore.dev>
References: <307444@nixpkgs.nixlore.dev> <307444.rc1885754895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307444#discussion_r1886319917
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/responsively-desktop/package.nix b/pkgs/by-name/re/responsively-desktop/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  fetchurl,
> +  appimageTools,
> +}:
> +
> +appimageTools.wrapType2 rec {
> +  pname = "responsively-desktop";

There's multiple different flavors of Responsively. There's two desktop applications and a browser extension. Responsively App can refer to any one of them where as being specific to the desktop app removes any ambiguity around it.

In saying this I'll probably change this to be responsively-app as I don't see us packaging the browser extension and if there is ever a need to package the legacy version it can be locked behind a argument we send to the derivation, override or something else.
