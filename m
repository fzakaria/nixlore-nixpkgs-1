From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Sun, 25 Feb 2024 15:12:48 +0000
Message-ID: <264621.c1962970599@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1962970599
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a final comment on:

> ```nix
>   environment.sessionVariables = {
>     INTEL_MEDIA_RUNTIME= "ONEVPL";
>     LIBVA_DRIVER_NAME = "iHD";
>     ONEVPL_SEARCH_PATH = lib.strings.makeLibraryPath (with pkgs; [oneVPL-intel-gpu]);
>   };
> ```

I didn't require `INTEL_MEDIA_RUNTIME` or `LIBVA_DRIVER_NAME`: they were picked up automatically.

To understand `ONEVPL_SEARCH_PATH`, it looks like `libvpl` gets a runtime implementation [according too](https://spec.oneapi.io/onevpl/latest/programming_guide/VPL_prg_session.html#onevpl-dispatcher):
1. Directories provided by the environment variable LD_LIBRARY_PATH.
2. Default path /lib, then /usr/lib or /lib64, and then /usr/lib64 on some 64 bit OSs. On Debian: /usr/lib/x86_64-linux-gnu.
3. Current working directory.
4. For backward compatibility with older spec versions, dispatcher also checks user-defined search folders which are provided by ONEVPL_SEARCH_PATH environmental variable.

So instead of using this environment variable, perhaps a wrapper around `ffmpeg` to set `LD_LIBRARY_PATH` would be appropriate?

EDIT: though maybe this would be best addressed in a separate PR.
