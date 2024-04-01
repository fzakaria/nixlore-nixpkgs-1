From: "KubC08" <KubC08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Nix package produces an invalid dev include directory
Date: Mon, 01 Apr 2024 15:15:00 +0000
Message-ID: <300092.c2029928340@nixpkgs.nixlore.dev>
In-Reply-To: <300092@nixpkgs.nixlore.dev>
References: <300092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300092#issuecomment-2029928340
X-GitHub-Login: KubC08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind elaborating how your build system looks like? The `.pc` files in the dev output appear to set an include path just like you do in the change above:

The only other part I have left from the build system is the premake5 file, other than that I do not modify anything else. Here's the script below:
```lua
---@diagnostic disable: undefined-global

function GetFromRoot(path)
    return string.format("%s/%s", _MAIN_SCRIPT_DIR, path)
end

BIN_DIR = GetFromRoot("bin/%{cfg.buildcfg}/%{cfg.platform}")
OBJ_DIR = GetFromRoot("obj/%{cfg.buildcfg}/%{cfg.platform}/%{prj.name}")

workspace("X")
    configurations({ "Debug", "Release" })
    platforms({ "Linux" })
    architecture("x86_64")

    filter({ "platforms:Linux" })
        system("linux")
        defines({"_UNIX"})

    project("X")
        kind("SharedLib")
        language("C++")
        cppdialect("C++20")
        targetdir(BIN_DIR)
        objdir(OBJ_DIR)

        
        files({
            "src/**.h", "src/**.hpp", "src/**.hh",
            "src/**.cpp", "src/**.cc"
        })
        includedirs({ "src" })

        libdirs({ "lib" })
        externalincludedirs({
            "external",
        })
        links({ "lua:shared" })


        filter("configurations:Debug")
            defines({"DEBUG"})
            symbols("On")

        filter("configurations:Release")
            defines({"NDEBUG"})
            optimize("On")
```

upon trying to build it without the "fix" I get the following output from nix-cmd.pc:
```
prefix=/nix/store/cydbsmqkxk30didm1rlz8ffk5wfa9gva-nix-2.18.2
libdir=/nix/store/cydbsmqkxk30didm1rlz8ffk5wfa9gva-nix-2.18.2/lib
includedir=/nix/store/crg277a2q85zgsz2599d3x0nmz9vf709-nix-2.18.2-dev/include

Name: Nix
Description: Nix Package Manager
Version: 2.18.2
Libs: -L${libdir} -lnixcmd
Cflags: -I${includedir}/nix -std=c++2a
```

After dumping the NIX_CFLAGS_COMPILE I ended up getting the following output (removed the other junk to make it smaller):
```
-frandom-seed=xzgm8nqvll -isystem /nix/store/crg277a2q85zgsz2599d3x0nmz9vf709-nix-2.18.2-dev/include -isystem /nix/store/crg277a2q85zgsz2599d3x0nmz9vf709-nix-2.18.2-dev/include
```

And yes, it was duplicated directly in the dump of the environment variable.
Edit: I should mention that the printenv dump was set in "preBuild".
