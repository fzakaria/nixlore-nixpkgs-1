From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Wed, 19 Mar 2025 23:48:21 +0000
Message-ID: <345267.c2738543060@nixpkgs.nixlore.dev>
In-Reply-To: <345267@nixpkgs.nixlore.dev>
References: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267#issuecomment-2738543060
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to override exiftool's version is with overlays:
```
nixpkgs = import nixpkgs {
        overlays = [
          (final: prev: {
            exiftool = prev.exiftool.overrideAttrs (f: p: {
              version = "12.70";
              src = pkgs.fetchurl {
                url = "https://exiftool.org/Image-ExifTool-12.70.tar.gz";
                hash = "sha256-TLJSJEXMPj870TkExq6uraX8Wl4kmNerrSlX3LQsr/4=";
              };
            });
          })
        ];
};

...

services.nextcloud = {
  settings = {
    "memories.exiftool" = "${pkgs.exiftool}/bin/exiftool";
    "memories.exiftool_no_local" = false;
  };
};
```
