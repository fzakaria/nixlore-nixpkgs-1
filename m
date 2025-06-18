From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-runtime: build failure
Date: Wed, 18 Jun 2025 16:32:05 +0000
Message-ID: <414786.c2984937117@nixpkgs.nixlore.dev>
In-Reply-To: <414786@nixpkgs.nixlore.dev>
References: <414786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414786#issuecomment-2984937117
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem to be failing on hydra. Any change this is due to some local setting or running out of space in /build/?

It's not running out of space, the build log itself outputs the current free space multiple times while building, the last one being:

```
 Filesystem      Size  Used Avail Use% Mounted on
  rpool           3.1T  469G  2.6T  16% /build
```

You're right that it might be due to some local setting, but which one? I don't even understand what the failure is, unfortunately...

The local setting which most often (although still rarely) causes build issues is this one:
```Nix
  nixpkgs = {
    localSystem = {
      gcc = {
        arch = "znver1";
        tune = "znver1";
      };
      system = "x86_64-linux";
    };
  };
```

i.e. My system is built with Zen-specific optimizations, although so far this has only caused trouble in software that is too sensitive to floating point rounding results...

I've been using this setting for years though, and I had never ran into this issue before, that is until I upgraded to NixOS 25.05.
