From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imhex: 1.33.2 -> 1.35.3; fix RUNPATH and formatting
Date: Sun, 30 Jun 2024 01:31:33 +0000
Message-ID: <323501.c2198396557@nixpkgs.nixlore.dev>
In-Reply-To: <323501@nixpkgs.nixlore.dev>
References: <323501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323501#issuecomment-2198396557
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this is the correct fix.

On my system, `imhex` is failing to start because `glfw` calls `dlopen("libwayland-client.so.0")` but `dlopen()` fails to open the library. The code in question comes from here:

https://github.com/glfw/glfw/blob/7b6aead9fb88b3623e3b3725ebb42670cbe4c579/src/wl_init.c#L514

This is an strace:
```
 982   │ write(3, "[02:23:40] [INFO]  [main | Main]"..., 104) = 104
 983   │ openat(AT_FDCWD, "/etc/sane-libs/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 984   │ openat(AT_FDCWD, "/nix/store/xb59jda2vw545dg9nllldx82w36zrjr3-libXrandr-1.5.4/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 985   │ openat(AT_FDCWD, "/nix/store/xkiv94vn38wdw8y1mmjl5xwwskyz0h7n-libXinerama-1.1.5/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 986   │ openat(AT_FDCWD, "/nix/store/4wdi47sz9jj6xb3dnnqajrc4y3isqjsg-libXcursor-1.2.2/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 987   │ openat(AT_FDCWD, "/nix/store/9z7w5dw20wmsc5bfm3gbmdhlicpwcbv8-libXi-1.8.1/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 988   │ openat(AT_FDCWD, "/nix/store/yi2gj7888r7fzc3dnynh8f00wfva69dr-glibc-2.39-52/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 989   │ openat(AT_FDCWD, "/nix/store/yi2gj7888r7fzc3dnynh8f00wfva69dr-glibc-2.39-52/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 990   │ openat(AT_FDCWD, "/nix/store/yi2gj7888r7fzc3dnynh8f00wfva69dr-glibc-2.39-52/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 991   │ openat(AT_FDCWD, "/nix/store/c6s854sg2kbnq3nclgw2ygyx29hcf05w-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 992   │ newfstatat(AT_FDCWD, "/nix/store/c6s854sg2kbnq3nclgw2ygyx29hcf05w-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v3/", 0x7ffe62001270, 0) = -1 ENOENT (No such file or directory)
 993   │ openat(AT_FDCWD, "/nix/store/c6s854sg2kbnq3nclgw2ygyx29hcf05w-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 994   │ newfstatat(AT_FDCWD, "/nix/store/c6s854sg2kbnq3nclgw2ygyx29hcf05w-xgcc-13.2.0-libgcc/lib/glibc-hwcaps/x86-64-v2/", 0x7ffe62001270, 0) = -1 ENOENT (No such file or directory)
 995   │ openat(AT_FDCWD, "/nix/store/c6s854sg2kbnq3nclgw2ygyx29hcf05w-xgcc-13.2.0-libgcc/lib/libwayland-client.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
 996   │ newfstatat(AT_FDCWD, "/nix/store/c6s854sg2kbnq3nclgw2ygyx29hcf05w-xgcc-13.2.0-libgcc/lib/", {st_mode=S_IFDIR|0555, st_size=4, ...}, 0) = 0
 997   │ write(3, "[02:23:40] [FATAL] [main | Main]"..., 74) = 74
```

As you can see, `libwayland-client.so.0` cannot be found when `glfw` calls `dlopen()`.

So I think that this issue should not be fixed in `imhex`, but rather in `glfw`, so that it works for all programs that use `glfw`.

One potential fix for `glfw` could be to do something like it is done here:

https://github.com/NixOS/nixpkgs/blob/079457313a259f66e32acc08a52bc54ff88dce43/pkgs/development/python-modules/matplotlib/default.nix#L114-L117

That said, I don't know much about how `dlopen()` is supposed to work on NixOS to be sure about whether this is the correct way to fix this.

cc `glfw` maintainers @MarcWeber @Twey
