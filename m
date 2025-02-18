From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: add udev rules for user access
Date: Tue, 18 Feb 2025 16:52:12 +0000
Message-ID: <379379.rc1960136169@nixpkgs.nixlore.dev>
In-Reply-To: <379379.rc1960130560@nixpkgs.nixlore.dev>
References: <379379@nixpkgs.nixlore.dev> <379379.rc1960130560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379379#discussion_r1960136169
X-GitHub-Login: justinas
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

Do you mean do something like link to the upstream instructions, as in this PR? https://github.com/TechxArtisanStudio/Openterface_QT/blob/b1ed50672913ab30dc64e93be121647974403316/README.md#for-linux-users

I can do that, although the rules are different - the device IDs are acquired by my own testing.
