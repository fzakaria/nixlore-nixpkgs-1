From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs/importNpmLock: init source overrides option
Date: Fri, 06 Sep 2024 07:29:58 +0000
Message-ID: <338973.c2333425632@nixpkgs.nixlore.dev>
In-Reply-To: <338973@nixpkgs.nixlore.dev>
References: <338973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338973#issuecomment-2333425632
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis What do you think ?

I didn't see the introduction of `buildNodeModules` early enough. Maybe we should factor this afterwards such that both can use the same node_modules source?

EDIT: 

Something like spltting the argument list, such that that all arguments are transparently forwarded and we dont need to maintain seperate interfaces
```

 buildNodeModules =
    importLockArgs: {
    # ...
    , derivationArgs ? { }
    , nodejs ? pkgs.nodejs_latest
    }:
...
npmDeps = self.importNpmLock importLockArgs

```
