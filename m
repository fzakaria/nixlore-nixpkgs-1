From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] package overrides using a mini module system
Date: Sun, 15 Sep 2024 04:15:40 +0000
Message-ID: <312432.rc1759960499@nixpkgs.nixlore.dev>
In-Reply-To: <312432.rc1759740858@nixpkgs.nixlore.dev>
References: <312432@nixpkgs.nixlore.dev> <312432.rc1759740858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312432#discussion_r1759960499
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -337,49 +142,835 @@
> [...]
> +            gate = enable.gpl;
> +            packages = { inherit x264; };
> +            flagPrefix = "lib";
> +          };
> +          x265 = {
> +            gate = enable.gpl;
> +            packages = { inherit x265; };
> +            flagPrefix = "lib";

Overriding one value of an ffmpegFlag appears to override the entire ffmpegFlag. I thought submodules would handle this but I guess it's back to the drawing board...

Perhaps we do need https://github.com/NixOS/nixpkgs/pull/296979 for this.
