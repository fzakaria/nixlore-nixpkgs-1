From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: add udev rules for user access
Date: Wed, 19 Feb 2025 14:29:52 +0000
Message-ID: <379379.rc1961788727@nixpkgs.nixlore.dev>
In-Reply-To: <379379.rc1960130560@nixpkgs.nixlore.dev>
References: <379379@nixpkgs.nixlore.dev> <379379.rc1960130560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379379#discussion_r1961788727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openterface-qt/package.nix b/pkgs/by-name/op/openterface-qt/package.nix
> @@ -4,9 +4,21 @@
> [...]
>    copyDesktopItems,
>    fetchFromGitHub,
> +  writeText,
>    qt6,
>    libusb1,
>  }:
> +let
> +  udevRules = writeText "60-openterface.rules" ''

Yep. So that the next person could replicate the text without having to research everything on their own :)
