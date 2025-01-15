From: "foresense" <foresense@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Wed, 15 Jan 2025 09:25:38 +0000
Message-ID: <345267.c2592102831@nixpkgs.nixlore.dev>
In-Reply-To: <345267@nixpkgs.nixlore.dev>
References: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267#issuecomment-2592102831
X-GitHub-Login: foresense
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this, my instance kept complaining that it needed a very specific version of exiftool.

```nix
  services.nextcloud =
    let
      exiftool_1270 = pkgs.perlPackages.buildPerlPackage rec {
        # NOTE nextcloud-memories needs this specific version of exiftool
        pname = "Image-ExifTool";
        version = "12.70";
        src = pkgs.fetchFromGitHub {
          owner = "exiftool";
          repo = "exiftool";
          rev = version;
          hash = "sha256-YMWYPI2SDi3s4KCpSNwovemS5MDj5W9ai0sOkvMa8Zg=";
        };
        nativeBuildInputs = lib.optional pkgs.stdenv.hostPlatform.isDarwin pkgs.shortenPerlShebang;
        postInstall = lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
          shortenPerlShebang $out/bin/exiftool
        '';
      };
    in
    {
      
      ...

      settings = {
        "memories.exiftool_no_local" = false;
        "memories.exiftool" = "${exiftool_1270}/bin/exiftool";
      };
    };
```
