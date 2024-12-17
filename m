From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Tue, 17 Dec 2024 16:58:46 +0000
Message-ID: <333545.rc1888892602@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1888892602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,137 @@
> [...]
> +    test "$(grep "get[a-zA-Z]*('node_binary'" recognize/lib/**/*.php | wc -l)" -eq 0
> +
> +
> +
> +    # Skip trying to install it... (less warnings in the log)
> +    sed  -i '/public function run/areturn ; //skip' recognize/lib/Migration/InstallDeps.php
> +
> +    ln -s ${ffmpeg}/bin/ffmpeg recognize/node_modules/ffmpeg-static/ffmpeg

```suggestion
    ln -s ${lib.getExe ffmpeg} recognize/node_modules/ffmpeg-static/ffmpeg
