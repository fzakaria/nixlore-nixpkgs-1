From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Tue, 03 Sep 2024 04:09:13 +0000
Message-ID: <327982.c2325567523@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2325567523
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for late.

> is not being applied because it's appending to `mozconfig` (that doesn't exist) and `surfer build` overrides.

It's actually applies, `mozconfig` was defined at
```nix
mozconfig = ''
  ac_add_options --disable-bootstrap
  ac_add_options --with-libclang-path=${llvmPackagesBuildBuild.libclang.lib}/lib
  ac_add_options --with-wasi-sysroot=${wasiSysRoot}
'';
```

And there is a `customConfig` in Surfer's build command that reads a `mozconfig` in `$pwd`
```ts
// Allow a custom config to be placed in /mozconfig. This will not be committed
// to origin
let customConfig = existsSync(join(process.cwd(), 'mozconfig'))
  ? readFileSync(join(process.cwd(), 'mozconfig')).toString()
  : ''
```
https://github.com/zen-browser/surfer/blob/main/src/commands/build.ts#L70-L74

`echo ${mozconfig} > mozconfig` will write `mozconfig` to `./mozconfig`, so it works fine.
