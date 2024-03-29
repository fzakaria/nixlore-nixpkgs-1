From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Fri, 29 Mar 2024 20:37:35 +0000
Message-ID: <299088.c2027714092@nixpkgs.nixlore.dev>
In-Reply-To: <299088@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#issuecomment-2027714092
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting--can you expound on this for my info? I thought darwin-specific stuff should go under os-specific/darwin. If not, then I'm not sure what the point of that scope is in the first place. Is it obsolete?

The reply I got on Matrix when I asked was that new stuff should be added to `by-name`. It’s fine if it’s platform-specific as long as `meta.platforms` is set appropriately. I’m planning to move MoltenVK over soon, and I’m reworking my (unmerged) D3DMetal package PR to put it there.

> As the PR currently stands, it's only one extra setup hook called darwin.fixDylibReferences. The description of what it does is in the comments, and to see it in action I've updated one package (mupdf) to use it, so you can see what it would look like.

What I was hoping to see is something added to the PR description indicating what it does. If I’m reading the comments correctly, it’s replacing references to `tmp/build/dir/path/libfoo.dylib` with `$out/lib/libfoo.dylib`. Am I understanding correctly?

> But @wegank brought up the idea of not adding a separate setuphook, but instead merging it with the existing fixDarwinDylibNames setuphook--that hook is about fixing the libraries themselves. That's all that's been happening so far.

That hook is about turning relative install names into absolute ones. I’m not sure about merging it with what you want to do, but I’m not very familiar with `autoPatchelfHook`. The documentation of `autoPatchelfHook` describes it as doing something seemingly different (automatically finding missing libraries).

> Context about the existing  fixDarwinDylibNames hook (which I didn't change at all here): as I understand it: a dylib is aware of its own "name", which can the full absolute path, or just the filename. When the dynamic linker tries to link a library, it will only accept a library whose own name matches exactly how it was referenced: if you try to link a library by specifying an absolute path, it must have its own "name" set to the absolute path, as well, or it won't match. Obviously in Nix we want to use absolute paths, so we have this hook which automatically executes during fixupPhase to find any freshly built dynlib which refers to itself by bare filename instead of absolute path, and changes that to be the absolute path. <-- I think this is what it does but please correct me if I'm wrong.

You can link a dylib if its install name points to somewhere else, but when you run the binary linked against it, it will expect to find the dylib there. For example:
```bash
$ cat test.c
#include <stdio.h>
void hello(void) { printf("Hello!"); }
$ clang -dynamiclib -install_name /tmp/libhello.dylib test.c -o libhello.dylib
$ cat main.c
extern void hello(void);
int main() { hello(); }
$ ./main
dyld[55670]: Library not loaded: /tmp/libhello.dylib
  Referenced from: <813B9A7B-E3A8-3C3B-BF91-A19CE3DB948C> /Users/reckenrode/Developer/main
  Reason: tried: '/tmp/libhello.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/tmp/libhello.dylib' (no such file), '/tmp/libhello.dylib' (no such file), '/private/tmp/libhello.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/libhello.dylib' (no such file), '/private/tmp/libhello.dylib' (no such file)
fish: Job 1, './main' terminated by signal SIGABRT (Abort)
$ mv libhello.dylib /tmp
$ ./main
Hello!⏎
```
I assume what’s happening with mupdf is it’s not setting the install name when it links its dylibs, so they’re defaulting to what was specified on the command-line. For example, if I remove `-install_name` the `clang` invocation above, I get `./libhello.dylib` as the install name. If mupdf’s build system could be fixed to do the right thing (setting the install name when it links the dylibs), the hook wouldn’t be necessary.

Obviously, if that’s not possible, then a hook to do the clean up automatically would be useful. If it can also find dependencies that point to system libs, that would also be nice (assuming that’s what `autoPatchelfHook` does): e.g., remapping `/usr/lib/libconv.dylib` to `/nix/store/<hash>-libiconv-1.17/lib/libiconv.dylib` if you have `libiconv` in your dependencies.
