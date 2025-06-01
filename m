From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rofi-{emoji,rbw}: move to pkgs/by-name, update and remove some antipatterns
Date: Sun, 01 Jun 2025 15:38:52 +0000
Message-ID: <410737.rc2119267275@nixpkgs.nixlore.dev>
In-Reply-To: <410737.patch.2e28c9f6db72@nixpkgs.nixlore.dev>
References: <410737@nixpkgs.nixlore.dev> <410737.patch.2e28c9f6db72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410737#discussion_r2119267275
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-rbw/package.nix b/pkgs/by-name/ro/rofi-rbw/package.nix
> @@ -1,10 +1,7 @@
> [...]
>    lib,
> -  buildPythonApplication,
> +  python3Packages,
>    fetchFromGitHub,
> -  configargparse,
> -  setuptools,
> -  poetry-core,
>    rbw,

Hmm this is technically a small breaking change, as someone who overridden those params would have to change the way they override.
I'm not sure how okay it is to change this 🤔
Maybe just add a mention in the release notes?
