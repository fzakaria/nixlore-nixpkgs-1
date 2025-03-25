From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-patchelf: doesn't use existing RPATHs from executables
Date: Tue, 25 Mar 2025 02:09:01 +0000
Message-ID: <392940.c2749862856@nixpkgs.nixlore.dev>
In-Reply-To: <392940@nixpkgs.nixlore.dev>
References: <392940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392940#issuecomment-2749862856
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the glob in `populate_cache` to `*` does fix the problem, but I'm not sure if that's the right approach.

`populate_cache` currently does two things: 

- add all .so files being patched to the cache (so they are preferred)

```
    # Add all shared objects of the current output path to the cache,
    # before lib_dirs, so that they are chosen first in find_dependency.
```

- recursively add all .so files in all rpaths to the cache

I'm not sure the latter is a good idea.  Should we perhaps limit existing RPATHs to have an effect only on the ELF containing them?

`populate_cache` is also used on the lib dirs, where it probably does make sense to limit it to .so files, and to recurse (though maybe it should be optional?).
