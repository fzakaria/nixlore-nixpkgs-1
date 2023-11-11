From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mpvScripts.simple-mpv-webui:_2.1.0_=E2=86=92_3.?= =?utf-8?q?0.0?=
Date: Sat, 11 Nov 2023 20:08:07 +0000
Message-ID: <266505.rc1390279430@nixpkgs.nixlore.dev>
In-Reply-To: <266505.patch.8438431b9f87@nixpkgs.nixlore.dev>
References: <266505@nixpkgs.nixlore.dev> <266505.patch.8438431b9f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266505#discussion_r1390279430
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
> @@ -4,19 +4,46 @@
> [...]
> +    scriptPath = args.scriptPath or "./${scriptName}";
> +    scriptDir = "$out/share/mpv/scripts";
> +  in
>    stdenvNoCC.mkDerivation (lib.attrsets.recursiveUpdate {
>      dontBuild = true;
>      preferLocalBuild = true;
>  
> +    postUnpack = lib.optionalString cleanSource ''

is this still needed?
