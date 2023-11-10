From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbnail: Refactor with `buildLua`
Date: Fri, 10 Nov 2023 23:47:19 +0000
Message-ID: <266510.rc1390037212@nixpkgs.nixlore.dev>
In-Reply-To: <266510.patch.6a25a622360a@nixpkgs.nixlore.dev>
References: <266510@nixpkgs.nixlore.dev> <266510.patch.6a25a622360a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266510#discussion_r1390037212
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/thumbnail.nix b/pkgs/applications/video/mpv/scripts/thumbnail.nix
> @@ -12,24 +12,15 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -  passthru.scriptName = "mpv_thumbnail_script_{client_osc,server}.lua";
> +  scriptPath = "mpv_thumbnail_script_{client_osc,server}.lua";
>  
>    meta = with lib; {
>      description = "A lua script to show preview thumbnails in mpv's OSC seekbar";
>      homepage = "https://github.com/marzzzello/mpv_thumbnail_script";
> -    changelog = "https://github.com/marzzzello/mpv_thumbnail_script/releases/tag/${version}";
> +    changelog = "${meta.homepage}/releases/tag/${version}";

No need for this macro expansion.
