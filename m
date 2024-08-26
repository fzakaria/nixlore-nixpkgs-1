From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: unpin FFmpeg 6
Date: Mon, 26 Aug 2024 00:17:16 +0000
Message-ID: <337319.rc1730470219@nixpkgs.nixlore.dev>
In-Reply-To: <337319.patch.fbb4515fdf17@nixpkgs.nixlore.dev>
References: <337319@nixpkgs.nixlore.dev> <337319.patch.fbb4515fdf17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337319#discussion_r1730470219
X-GitHub-Login: mweinelt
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

```suggestion
              default = lib.getExe pkgs.ffmpeg-headless;
              defaultText = literalExpression "lib.getExe pkgs.ffmpeg-headless";
```

Feel free to unpin entirely. Upstream's ffmpeg support story is good.
