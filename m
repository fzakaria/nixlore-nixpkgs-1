From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts: Add `buildLua` helper
Date: Wed, 08 Nov 2023 14:28:59 +0000
Message-ID: <265676.rc1386709179@nixpkgs.nixlore.dev>
In-Reply-To: <265676.patch.54d250735ad3@nixpkgs.nixlore.dev>
References: <265676@nixpkgs.nixlore.dev> <265676.patch.54d250735ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265676#discussion_r1386709179
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
> @@ -1,14 +1,17 @@
> [...]
>  
>  let
> -  script = { n, ... }@p:
> -    stdenvNoCC.mkDerivation (lib.attrsets.recursiveUpdate {
> -      pname = "mpv_${n}";
> -      passthru.scriptName = "${n}.lua";
> -
> +  camelToKebab = let

i find it slight overkill to have this function for single-use here. but maybe it could be moved to lib/strings.nix
