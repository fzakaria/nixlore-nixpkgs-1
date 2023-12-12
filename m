From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mpvScripts.{blacklistExtensions,_seekTo}:_unsta?= =?utf-8?q?ble-2022-10-02_=E2=86=92_2023-11-25?=
Date: Tue, 12 Dec 2023 18:21:06 +0000
Message-ID: <272108.rc1424412295@nixpkgs.nixlore.dev>
In-Reply-To: <272108.rc1424337362@nixpkgs.nixlore.dev>
References: <272108@nixpkgs.nixlore.dev> <272108.rc1424337362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272108#discussion_r1424412295
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
> @@ -1,27 +1,55 @@
> [...]
> +  inherit (lib) getAttrs recursiveUpdate;
> +
>    camelToKebab = let
>      inherit (lib.strings) match stringAsChars toLower;
>      isUpper = match "[A-Z]";
>    in stringAsChars (c: if isUpper c != null then "-${toLower c}" else c);
>  
> +  repoMetadata = lib.importJSON ./occivink.json;

Because `nix-update` and friends seem incapable of handling the case where the drv is produced by an `mkDerivation` wrapper.

I addressed some of it in #273195, but I don't think that was enough for this case to work. (Otherwise, I'd *very gladly* just stuff a premade updater in there)
