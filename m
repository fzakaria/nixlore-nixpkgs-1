From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zarf: add shell completion
Date: Mon, 22 Jul 2024 12:24:35 +0000
Message-ID: <328975.c2242830419@nixpkgs.nixlore.dev>
In-Reply-To: <328975@nixpkgs.nixlore.dev>
References: <328975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328975#issuecomment-2242830419
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you guard the generation of the completions for cross-compilation, e.g. `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`?
> 
> I'm not 100% sure you mean by this, do you mind elaborating?

If you build the executable for a platform that cannot be run from the build platform itself, the generation of the shell completion files will fail. For example, if you run this on the current state of the PR:

```
$ nix build .#pkgsCross.aarch64-multiplatform.zarf -L
[...]
Running phase: installPhase
evaling implicit 'postInstall' string hook
/nix/store/wnbrksan5znxv61w053kvq0n980yvhs2-stdenv-linux/setup: line 178: /nix/store/m6ngbcd95zxzn28kml1wm50bhkf656rx-zarf-aarch64-unknown-linux-gnu-0.35.0/bin/zarf: cannot execute binary file: Exec format error
```
 
The PR I linked should have a clear example how to use the condition.

> > Also, the most common practice is to generate and install shell completions in one step, without temp files, see for example #327130 .
> 
> Sure, I can update the PR in a little bit, thank you.

Another small nitpick, there is some (not very clearly defined) order that people like to see in the attributes (https://github.com/jtojnar/nixpkgs-hammering/blob/0c54b7121a21f79e580773a46fc8d51482dc1d1c/explanations/attribute-ordering.md); in this case `nativeBuildInputs` should probably come between `proxyHash` and `preBuild`.
