From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Fri, 19 Jan 2024 11:03:18 +0000
Message-ID: <287764.c1937002652@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002652
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I appreciate everyone chiming in, but we should try to keep this relevant and "noise-free". Maybe we should close or lock this issue, and actually open one in Nixpkgs instead.

First off, yes, there has been some work and exploration happening related to this issue, e.g. https://github.com/NixOS/nixpkgs/pull/248547/ and the PRs referenced therein.

The way (glibc's) dynamic loader handles `DT_RUNPATH` today (compared to `DT_RPATH`) presents a relatively deep issue to how Nixpkgs chooses to link shared libraries. This is only an issue when using Nixpkgs programs on other (FHS) distributions, and only when they abuse something like `LD_LIBRARY_PATH`.

This repo is concerned specifically with the development of Nix. Nixpkgs-specific issues (e.g. dynamic loading errors in `hello`, as opposed to the `nix` binary) should be reported in https://github.com/NixOS/nixpkgs/issues/.

Before posting any new reports in this issue, please test which libc and libstdc++ the Nix binary ends up loading: try running `LD_DEBUG=libs nix --version` (similarly, if reporting to Nixpkgs, `LD_DEBUG=libs hello`) and gist the logs. Do verify the logs mention loading `libc.so*` from a FHS location like `/usr/lib`. The logs will also mention why the loader chose to look up the library in `/usr/lib`. If the logs say that `/usr/lib` was in the `LD_LIBRARY_PATH`, you've encountered the exact same issue and reporting it will add noise:

```
   3479124:     find library=libc.so.6 [0]; searching                                                     
   3479124:      search path=/usr/lib             (LD_LIBRARY_PATH)                   
   3479124:       trying file=/usr/lib/libc.so.6                                   
   3479124:      search path=/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-xxxxxxx-3.11.6/lib             (RUNPATH from file /nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-xxxxxxx-3.11.6/bin/xxxxxx)
   3479124:       trying file=/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-xxxxxxx-3.11.6/lib/libc.so.6 
...
```

FWIW, I tried running `LD_DEBUG=libs LD_LIBRARY_PATH=/usr/lib nix --version` on my NixOS system with nix deployed from Nixpkgs, and it the logs showed an empty `LD_LIBRARY_PATH`, indicating that `nix` probably unsets the variable. So I do not expect this specific issue to be encountered in Nix itself, only in other Nixpkgs-built software like `hello`:

```
   3771467:     find library=libc.so.6 [0]; searching                                                                                                                                                                
   3771467:      search path=           (LD_LIBRARY_PATH)
```

Do report if you get similar errors when using the `nix` binary and
- you've confirmed that your FHS environment doesn't force, in any obvious way, the dynamic loader to use the wrong libc instead of the one Nix directly links to through the RUNPATH;
- or you get linkage-related errors with the `nixStatic` (because it shouldn't involve any dynamic linkage).

---

@cab404 this shouldn't be an issue if you're not mixing different channels in your dev environment and not mixing the "system" and the dev environment's packages. The issue should only present itself when you try to load a library linked against a newer libc in a process that has already loaded the old libc. This might hypothetically happen with e.g. the impure userspace drivers deployed in `/run/opengl-driver/lib` in which case you do have to use work-arounds like nixGL. If you're observing this error under different circumstances, please file an issue in Nixpkgs (I'd appreciate a ping too).

If one needs help diagnosing, they should please reach out in the [Nix/NixOS support room](https://matrix.to/#/%23nix%3Anixos.org?via=someonex.net&via=matrix.org&via=techsaviours.org&via=flipdot.org) on matrix, or at https://discourse.nixos.org.

Thanks!
