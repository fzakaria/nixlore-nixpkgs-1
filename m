From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fancy: unstable-2021-10-11 -> unstable-2023-11-21
Date: Tue, 21 Nov 2023 04:05:54 +0000
Message-ID: <268845.c1820206232@nixpkgs.nixlore.dev>
In-Reply-To: <268845@nixpkgs.nixlore.dev>
References: <268845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268845#issuecomment-1820206232
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I removed it because it matches `pname` which is the default if mainProgram is not supplied

I believe setting mainProgram even if it matches pname is useful, eg. it removes warnings in eg. `lib.getExe`.

see
```
$ nix eval --impure --expr 'with import ./. {}; lib.getExe swaylock'
"/nix/store/0fw7sir0fhbjbidw3rsx8in4m879q7ca-swaylock-1.7.2/bin/swaylock"

$ nix eval --impure --expr 'with import ./. {}; lib.getExe swaylock-fancy'
trace: warning: getExe: Package swaylock-fancy-unstable-2021-10-11 does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
"/nix/store/8fnxjqrvqjx0j0q0agsgz7k13ci5ax9z-swaylock-fancy-unstable-2021-10-11/bin/swaylock-fancy-unstable"
```
