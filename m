From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] barebox: undrop & update code
Date: Wed, 01 Jul 2026 07:22:57 +0000
Message-ID: <416994.rc3503989768@nixpkgs.nixlore.dev>
In-Reply-To: <416994.patch.4544c27b88b8@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev> <416994.patch.4544c27b88b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994#discussion_r3503989768
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +        flex
> +        pkg-config
> +      ];
> +
> +      buildInputs = [
> +        libusb1
> +        lzop
> +        openssl

I tried to build a Barebox image for the Netgear RN102, which relies on cross-compilation, and these two dependencies needed to be in `nativeBuildInputs`. rather than `buildInputs`.
