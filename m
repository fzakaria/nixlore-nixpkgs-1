From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: unpin FFmpeg 6
Date: Mon, 26 Aug 2024 00:26:40 +0000
Message-ID: <337319.rc1730473604@nixpkgs.nixlore.dev>
In-Reply-To: <337319.rc1730470219@nixpkgs.nixlore.dev>
References: <337319@nixpkgs.nixlore.dev> <337319.rc1730470219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337319#discussion_r1730473604
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
> @@ -55,8 +55,8 @@ in
>            ffmpeg = {
>              bin = mkOption {
>                type = path;
> -              default = "${lib.getBin pkgs.ffmpeg_6-headless}/bin/ffmpeg";
> -              defaultText = literalExpression "\${lib.getBin pkgs.ffmpeg_6-headless}/bin/ffmpeg";
> +              default = lib.getExe pkgs.ffmpeg_7-headless;
> +              defaultText = literalExpression "lib.getExe pkgs.ffmpeg_7-headless";

I plan to optimistically unpin all FFmpeg 7 dependencies in the 6 → 7 bump with the intention of more aggressively pinning only those packages that truly need it going forward. So as with my previous PRs moving off old FFmpeg versions, this is just executable documentation that it does indeed work with 7 while the default is still 6 for now. I can change it if you’d like, but I’d prefer to get FFmpeg 7 deployed here now while waiting for the 6 → 7 bump in the next staging cycle.
