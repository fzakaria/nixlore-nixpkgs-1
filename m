From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmod: 2.6.2 -> 2.8.0
Date: Sat, 11 Jan 2025 17:27:02 +0000
Message-ID: <353324.c2585349705@nixpkgs.nixlore.dev>
In-Reply-To: <353324@nixpkgs.nixlore.dev>
References: <353324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353324#issuecomment-2585349705
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I'm getting an error when imagemagick is needed (I see it got removed as a dependency in the package here)
> 
> ```
> >>> Unpacking package…
> >>> Unpacking bittercoastsounds.zip
> >>> Unpacking bcsounds-umopp-3.2.0.2.tar.xz
> >>> Preparing source in "/tmp/portmod/media-audio/bitter-coast-sounds-1.0/work/bittercoastsounds"…
> INFO Applying patch /tmp/portmod/media-audio/bitter-coast-sounds-1.0/work/bcsounds-umopp-3.2.0.2/bcsounds-patch.yaml to bcsounds.esp
> Could not start dynamically linked executable: magick
> NixOS cannot run dynamically linked executables intended for generic
> linux environments out of the box. For more information, see:
> https://nix.dev/permalink/stub-ld
> Traceback (most recent call last):
>   File "/home/lenny/.local/share/portmod/repos/openmw/media-audio/bitter-coast-sounds/bitter-coast-sounds-1.0-r3.pybuild", line 41, in src_prepare
>     self.execute("magick convert Textures/Photodragon.tga Textures/Photodragon.dds")
>   File "/nix/store/3phz01ydhpjdwala2zm2k0ci4qdjvvg3-portmod-2.8.0/lib/python3.12/site-packages/portmodlib/execute.py", line 34, in execute
>     proc = subprocess.run(  # nosec B603
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/lib/python3.12/subprocess.py", line 571, in run
>     raise CalledProcessError(retcode, process.args,
> subprocess.CalledProcessError: Command '['magick', 'convert', 'Textures/Photodragon.tga', 'Textures/Photodragon.dds']' returned non-zero exit status 127.
> Successfully merged 9 packages before failure.
> Error occurred when attempting to merge media-audio/bitter-coast-sounds-1.0-r3::openmw
> ERROR: The prepare phase of the pybuild /home/lenny/.local/share/portmod/repos/openmw/media-audio/bitter-coast-sounds/bitter-coast-sounds-1.0-r3.pybuild failed.
> Do not report this error message by itself. There will be another error message from the sandboxed code for the actual problem, probably directly above this one.
> ```

@LennyPenny Did it work for you on a previous version of portmod? As far as I remember, when I tried to use portmod couple of years ago, the problem with bundled imagemagick was present already, and I had to manually delete it from portmod prefix to unblock myself.
I opened an [issue](https://gitlab.com/portmod/openmw-mods/-/issues/695) upstream, and hopefully soon more idiomatic solution to force usage of system-provided imagemagick will be added to portmod repository.
