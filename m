From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add withCdio option
Date: Tue, 24 Sep 2024 00:03:17 +0000
Message-ID: <344016.rc1772355406@nixpkgs.nixlore.dev>
In-Reply-To: <344016.rc1772349517@nixpkgs.nixlore.dev>
References: <344016@nixpkgs.nixlore.dev> <344016.rc1772349517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344016#discussion_r1772355406
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -46,6 +46,7 @@
>  , withBs2b ? withFullDeps # bs2b DSP library
>  , withBzlib ? withHeadlessDeps
>  , withCaca ? withFullDeps # Textual display (ASCII art)
> +, withCdio ? withFullDeps && withGPL # Audio CD grabbing

None of Arch, Fedora, or Debian enable it, and although `libcdio` still gets a reasonable volume of commits, it hasn’t seen a stable release in over half a decade. I think leaving it in the full variant is best for now.
