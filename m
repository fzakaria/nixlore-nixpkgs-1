From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mpvScripts.simple-mpv-webui:_2.1.0_=E2=86=92_3.?= =?utf-8?q?0.0?=
Date: Sat, 11 Nov 2023 17:08:25 +0000
Message-ID: <266505.rc1390255046@nixpkgs.nixlore.dev>
In-Reply-To: <266505.patch.183a4ceba7ff@nixpkgs.nixlore.dev>
References: <266505@nixpkgs.nixlore.dev> <266505.patch.183a4ceba7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266505#discussion_r1390255046
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix b/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix
> @@ -1,22 +1,19 @@
> [...]
> -  dontBuild = true;
> -  installPhase = ''
> -    mkdir -p $out/share/mpv/scripts
> -    cp -r webui.lua webui-page $out/share/mpv/scripts/
> -  '';
> +  scriptPath = ".";
>    passthru.scriptName = "webui.lua";
> +  preInstall = "rm -r screenshots tests *.md LICENSE setup.cfg";

I don't like this too much. Is `scriptPath=**/*.lua` possible?
