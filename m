From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-upnext: init at 1.1.9+matrix1
Date: Sat, 15 Jun 2024 04:13:37 +0000
Message-ID: <319239.rc1640741671@nixpkgs.nixlore.dev>
In-Reply-To: <319239.rc1639425561@nixpkgs.nixlore.dev>
References: <319239@nixpkgs.nixlore.dev> <319239.rc1639425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319239#discussion_r1640741671
X-GitHub-Login: aanderse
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

> "homepage" still needs to be set to Github to provide an easy clue for human maintainers.

i agree, good suggestion 👍



> we don't actually know where Kodi is pulling the sources for the package (or do we? I haven't found it).

they advertise this in the large xml file our updater uses... which might mean we could automatically update the value? i forget... but worth looking into perhaps 🤔



> some "blob" that Kodi provides under the name "upnext"

absolutely!  the `kodi` addon framework is truly a hot mess from a technical point of view and even moreso if you're a nix person - for example most skins modify their own source code as they run which is why we can't package them 🫠

i wish we could do better but when the system is as it is... i think we should accept how it is and try to provide the best value we can on this space

---

thanks for your comments @nvmd!
