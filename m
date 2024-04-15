From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig_0_11
Date: Mon, 15 Apr 2024 13:28:28 +0000
Message-ID: <299091.c2056858282@nixpkgs.nixlore.dev>
In-Reply-To: <299091@nixpkgs.nixlore.dev>
References: <299091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299091#issuecomment-2056858282
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a different build error on current master, though:

```
44 warnings generated.
[ 94%] Linking CXX executable zig2
[ 94%] Built target zig2
[100%] Building stage3
error: unable to create compilation: DarwinSdkNotFound
make[2]: *** [CMakeFiles/stage3.dir/build.make:73: stage3/bin/zig] Error 1
make[1]: *** [CMakeFiles/Makefile2:196: CMakeFiles/stage3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

EDIT: This seems to be the same issue as described here: https://github.com/NixOS/nixpkgs/issues/287861#issuecomment-1962225863

EDIT: Ok after further investigation, this seems to be a two part problem. Zig fails to build on darwin if sandboxing is enabled, which is bad, but a separate problem. My build error above was with `sandbox = true`. After setting it to `false`, running `sudo launchctl kickstart -k system/org.nixos.nix-daemon`, the build succeeds:

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.22.0pre20240320_7d2ead5`
$ nix build --rebuild .#zig                                                                                                                                                                                                          ✔  6s  NORMAL 
error: derivation '/nix/store/11994gmkr3yh42vmhm7gj8zi3k7q8p8n-zig-0.11.0.drv' may not be deterministic: output '/nix/store/970nac7jhjaa28pimh7q103509vyknhy-zig-0.11.0' differs
```

Going further, I can now build the commit that was identified in https://github.com/NixOS/nixpkgs/issues/290512#issuecomment-1961034069 to be the last working one:

```
$ git checkout ac60eaff15a3a96bbec69d4316ab538f8f00d235
$ nix build --rebuild .#zig
error: derivation '/nix/store/9437b781qs7zr12sqf9pwismjlksm5bw-zig-0.11.0.drv' may not be deterministic: output '/nix/store/agiipadnw6bdhibwd5gcvyhf4292qyh8-zig-0.11.0' differs
```

And then build the next one that broke the build:

```
$ git checkout checkout 1d8c2f118c356995b8b171c8729f8592297a3319
$ git log --oneline | head -2
1d8c2f118c35 CoreFoundation: apply hook to correct platform
ac60eaff15a3 Merge pull request #284319 from NixOS/backport-284101-to-staging-23.11
$ nix build .#zig
....
```

Well, that's running now, I have rebuild stdenv for it. ~~Will update when it's done.~~ aborted, see below.

EDIT: While that is running, I've also tried to build zig on the commit that [hydra failed for the first time](https://hydra.nixos.org/build/255106555), as that has most dependencies cached:

```
$ git worktree add ../nixpkgs-zigbroke 080a4a27
Preparing worktree (detached HEAD 080a4a27f206)
Updating files: 100% (40720/40720), done.
HEAD is now at 080a4a27f206 microsoft-edge: fix screen sharing on wayland
$ cd ../nixpkgs-zigbroke
$ nix build .#zig
$ result/bin/zig version
0.11.0
$ readlink -f result
/nix/store/xvw8ikyvk7jn2f3vj6xd9n1yxpgvk02r-zig-0.11.0
```

Hmm. This is very annoying. Zig not building in the sandbox means it's impure, so if the darwin build agents for hydra differ in their local setup from my machine, that could be the reason for the build failing.

I also built on ae10a6d, the commit of [the latest eval](https://hydra.nixos.org/eval/1805678), and the inputs to zig didn't change, so nix just used the already-built derivation.

EDIT: After looking at the hydra logs (should've done that before), the failure is precisely the one I got when sandbox was still enabled.

So we do need to fix the build in sandbox if we want to fix this build issue. The exact errors in the original post happened without sandbox, so was likely caused by the local setup.
