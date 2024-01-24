From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 24 Jan 2024 21:34:50 +0000
Message-ID: <264621.c1908953703@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1908953703
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @evanrichter Thanks for the Tip since in the normal branch blueZ won't compile I switched to the Cherry Picked version. While I am still not abel to use av1 qsv with ffmpeg the compile of your Branch still works.

did you override the compile options? Like this:

```nix
ffmpeg-full.override {
  withMfx = false;
  withVpl = true;
};
```

and maybe you need some environment variables too, I forget:
```nix
  environment.sessionVariables = {
    INTEL_MEDIA_RUNTIME= "ONEVPL";
    LIBVA_DRIVER_NAME = "iHD";
    ONEVPL_SEARCH_PATH = lib.strings.makeLibraryPath (with pkgs; [oneVPL-intel-gpu]);
  };
```
