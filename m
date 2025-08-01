From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Fri, 01 Aug 2025 16:07:23 +0000
Message-ID: <387158.c3145072538@nixpkgs.nixlore.dev>
In-Reply-To: <387158@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#issuecomment-3145072538
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have done some more investigating, since I wasn't happy with just duplicating the dependencies to the program directory.

# Here's what I found out:
This took a long time to research and I probably overlooked several things.

## Someone had this problem before
https://github.com/enzo1982/BoCA/issues/5

## The libraries are loaded thusly:
Let's take the *LAME* mp3-encoder as an example (there are additional issues with other encoders, but I'll get to them later on)

1. https://github.com/enzo1982/freac/blob/master/src/engine/encoder.cpp Contains the `Encoder` class used by freac. Its `Create` method instantiates an `EncoderComponent`.
2. An `EncoderComponent` is a type of the supporting library *BoCA* used by freac. `EncoderLAME` inherits from this class and has a method called `LoadLAMEDLL()` (https://github.com/enzo1982/BoCA/blob/b01af4fa6ab412369dcbe9f09960db94fc97f79c/components/encoder/lame/dllinterface.cpp#L60).
3. `LoadCodecDLL` returns an instance of `DynamicLoader` (https://github.com/enzo1982/BoCA/blob/b01af4fa6ab412369dcbe9f09960db94fc97f79c/runtime/common/utilities.cpp#L114). This function tries to load the library from the program directory and if that fails tries to load it globally.
4. `DynamicLoader` is a type contained in the *smooth* library freac depends on(https://github.com/enzo1982/smooth/blob/05aeb8fa9fd9434e31d27e521e5cd2c227cba6c7/classes/system/dynamicloader.cpp#L30). This class also tries to load the library from the program directory and if that fails resorts to loading it systemwide.
5. But wait, there's more! If both attempts to load something fail, it loops through all library directories obtained from the function `GetLibraryDirectories` (https://github.com/enzo1982/smooth/blob/05aeb8fa9fd9434e31d27e521e5cd2c227cba6c7/classes/system/dynamicloader.cpp#L146) which checks from where X11 is loaded???
6. `/usr/lib` and `/usr/local/lib` are returned, but as we are using NixOS, we don't care about those. It also checks `/etc/ld.so.conf` which also doesn't exist on NixOS.
7. Finally, if all things fail, it looks at `LD_LIBRARY_PATH`.

## The issue with library names
There is another issue I talked about earlier: library names. In the case of LAME, it correctly tries to load `mp3lame.so`, but looking at the code for the `.ogg` encoder, (https://github.com/enzo1982/BoCA/blob/b01af4fa6ab412369dcbe9f09960db94fc97f79c/components/encoder/vorbis/dllinterface.cpp#L53) I don't think the file is called `ogg.so` (it is actually called `libogg.so`).

## What can we do?

### Wrap with `LD_LIBRARY_PATH`
We could just use `wrapProgram`, together with `lib.makeLibraryPath` and specify the runtime dependencies that way. This however does not solve the issue I mentioned above. Also, using `LD_LIBRARY_PATH` in a package definition doesn't feel neither great nor clever to me.

### Hijack the communication with X11
This is something I haven't looked into. The program seems to talk to X11 to get some of its library paths. If there was a way we could inject our own values in there, that would somewhat solve our problem.

### `patchelf` the generated executable
According to (https://www.man7.org/linux/man-pages/man3/dlopen.3.html) `dlopen` should look at the `RUNPATH` defined in the executable, which we can influence with `patchelf --add-rpath ${lib.makeLibraryPath [<libs>]}`. I tried this, it does not work for some reason. `strace`-ing the program shows that it doesn't even try to look at the specified paths.

### Hardcode the library paths
We could just add a patch to the package, which bypasses the complicated lookup procedure and just put our filepaths in there.

What you would normally do in this case, as it seems from what I have read, is just patch the paths to the libraries in the `dlopen` call before building. In this case such an approach does not work, because the freac authors tried to be fancy and added multiple layers of abstraction to their project.

I hope I made atleast some sense.
