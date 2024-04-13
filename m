From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Sat, 13 Apr 2024 10:44:12 +0000
Message-ID: <303590.rc1563945324@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#discussion_r1563945324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
> @@ -53,6 +60,7 @@ stdenv.mkDerivation {
>        --replace /share/mattermost-desktop/mattermost-desktop /bin/mattermost-desktop
>  
>      makeWrapper '${lib.getExe electron_28}' $out/bin/${pname} \
> +      --set LD_LIBRARY_PATH "${libPath}" \

It's there an alternative to usong LD_LIBRARY_PATH?
