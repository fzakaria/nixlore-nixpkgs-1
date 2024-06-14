From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-upnext: init at 1.1.9+matrix1
Date: Fri, 14 Jun 2024 07:56:03 +0000
Message-ID: <319239.rc1639425561@nixpkgs.nixlore.dev>
In-Reply-To: <319239.patch.7e6aaafc5870@nixpkgs.nixlore.dev>
References: <319239@nixpkgs.nixlore.dev> <319239.patch.7e6aaafc5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319239#discussion_r1639425561
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildKodiAddon rec {
> +  pname = "upnext";
> +  namespace = "service.upnext";
> +  version = "1.1.9+matrix.1";
> +
> +  src = fetchzip {
> +    url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";

I think it makes sense to get the addon directly from its github repo with `fetchFromGitHub`, it will be easier to maintain the package. According to wiki, it's this one: https://github.com/im85288/service.upnext
