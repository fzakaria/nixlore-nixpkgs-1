From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: pass -fpermissive to C compiler
Date: Thu, 02 Jan 2025 01:02:28 +0000
Message-ID: <370050.r2526956779@nixpkgs.nixlore.dev>
In-Reply-To: <370050@nixpkgs.nixlore.dev>
References: <370050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370050#pullrequestreview-2526956779
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/gcc-14/porting_to.html

add `env.NIX_CFLAGS_COMPILE = "-fpermissive";` makes the build work with gcc-14. no need to pin to 13

perhaps better, only disable the new gcc-14 errors
```nix
  env.NIX_CFLAGS_COMPILE = toString (
    map (x: "-Wno-error=${x}") [
      "declaration-missing-parameter-type"
      "implicit-function-declaration"
      "implicit-int"
      "incompatible-pointer-types"
      "int-conversion"
      "return-mismatch"
    ]
  );
```
