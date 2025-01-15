From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_14
Date: Wed, 15 Jan 2025 04:56:37 +0000
Message-ID: <373400.c2591652299@nixpkgs.nixlore.dev>
In-Reply-To: <373400@nixpkgs.nixlore.dev>
References: <373400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373400#issuecomment-2591652299
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but then the build fails with:
> 
> ```
> Running phase: installCheckPhase
> ERROR: lua files not installed where expected!
> ```

probably not that hard to fix given it is in the lldb derivation tho it is odd that checks were just abandoned after lldb 14.

```
 doInstallCheck = lib.versionOlder release_version "15";

  # TODO: cleanup with mass-rebuild
  installCheckPhase = ''
    if [ ! -e $lib/${python3.sitePackages}/lldb/_lldb*.so ] ; then
        echo "ERROR: python files not installed where expected!";
        return 1;
    fi
  '' # Something lua is built on older versions but this file doesn't exist.
  + lib.optionalString (lib.versionAtLeast release_version "14") ''
    if [ ! -e "$lib/lib/lua/${lua5_3.luaversion}/lldb.so" ] ; then
        echo "ERROR: lua files not installed where expected!";
        return 1;
    fi
  '';
    
```

[edit] darwin doesn't have `$lib` since 733b2bc01d8bc9ab150a976865380325c3b3edc0 so that will break this. `2024-07-07 ` was the last successful build of `lldb_14`...
