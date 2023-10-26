From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: add removeAbiSuffix, use it
Date: Thu, 26 Oct 2023 05:29:13 +0000
Message-ID: <262838.c1780440061@nixpkgs.nixlore.dev>
In-Reply-To: <262838@nixpkgs.nixlore.dev>
References: <262838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262838#issuecomment-1780440061
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If curious, the hack is:

```
$ config.sub mips64el-linuxabin32
mips64el-unknown-linux-gnuabin32
```

Since `mips64el-linuxabin32` has only one hyphen, Nix will accept it as a value for `builtins.currentSystem`.
