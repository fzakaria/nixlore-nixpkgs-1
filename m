From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: build from source instead of .jar files
Date: Mon, 07 Dec 2026 06:50:37 +0000
Message-ID: <596297.rc4821862182@nixpkgs.nixlore.dev>
In-Reply-To: <596297.patch.2f7a4c1185c3@nixpkgs.nixlore.dev>
References: <596297@nixpkgs.nixlore.dev> <596297.patch.2f7a4c1185c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596297#discussion_r4821862182
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207065037.yBs1axpIHhhKfBUXuVGZYuWn-W_USdHpFgn1GfiQx1s@z>

> diff --git a/pkgs/by-name/jo/josm/package.nix b/pkgs/by-name/jo/josm/package.nix
> @@ -1,80 +1,120 @@
> [...]
>      updateScript = ./update.sh;
>    };
>  
>    meta = {
>      description = "Extensible editor for OpenStreetMap";
>      homepage = "https://josm.openstreetmap.de/";
>      changelog = "https://josm.openstreetmap.de/wiki/Changelog";
> -    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];

Since `rdeps` still contains a lot of jars this attribute should be transferred to `rdeps.meta` instead.
