From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 18:11:13 +0000
Message-ID: <312887.c2119318180@nixpkgs.nixlore.dev>
In-Reply-To: <312887@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#issuecomment-2119318180
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In response to @raboof:

> * for 'end-user' programs, the JDK should just be specified in the derivation, so for those you shouldn't need this module

I agree. This is not the intended use-case here. I mention how it is possible to pass JDKs to Gradle, for example, which fits this use-case.

> * for 'developer' environments, the 'appropriate' JDKs might differ per project, so installing them 'globally' as a module doesn't make too much sense.

This is why it is opt-in (currently tied to `programs.java.enable`). Note however, that the proposal also works with regular profiles, without NixOS. You don't have to use the "global" profile via `/run/current-system/sw/lib/jvm`, you can point your detection mechanism at an arbitrary profile/environment. For example:

```
$ nix profile install .#adoptopenjdk-hotspot-bin-8 --priority 7
$ ls ~/.nix-profile/lib/jvm
adoptopenjdk-hotspot-bin-8.0.372
$ nix profile install .#adoptopenjdk-hotspot-bin-11 --priority 7
$ ls ~/.nix-profile/lib/jvm
adoptopenjdk-hotspot-bin-8.0.372  adoptopenjdk-hotspot-bin-11.0.19
$ nix profile list
Index:              0
Store paths:        [...]

Index:              1
Store paths:        /nix/store/...-home-manager-path

Index:              2
Flake attribute:    legacyPackages.x86_64-linux.adoptopenjdk-hotspot-bin-8
Original flake URL: git+file:///home/lorenz/src/github.com/NixOS/nixpkgs
Locked flake URL:   git+file:///home/lorenz/src/github.com/NixOS/nixpkgs?ref=refs/heads/jvm&rev=3a9db7691302d62a6d9020c927a791f0ddbfba86
Store paths:        /nix/store/4q4d79yp3sj9310kcxajh6y7gyjg5j4q-adoptopenjdk-hotspot-bin-8.0.372

Index:              3
Flake attribute:    legacyPackages.x86_64-linux.adoptopenjdk-hotspot-bin-11
Original flake URL: git+file:///home/lorenz/src/github.com/NixOS/nixpkgs
Locked flake URL:   git+file:///home/lorenz/src/github.com/NixOS/nixpkgs?ref=refs/heads/jvm&rev=3a9db7691302d62a6d9020c927a791f0ddbfba86
Store paths:        /nix/store/yd3x5x25k66byrwrl6qq7z3caqqqips0-adoptopenjdk-hotspot-bin-11.0.19
% nix profile remove /nix/store/4q4d79yp3sj9310kcxajh6y7gyjg5j4q-adoptopenjdk-hotspot-bin-8.0.372
removing 'git+file:///home/lorenz/src/github.com/NixOS/nixpkgs#legacyPackages.x86_64-linux.adoptopenjdk-hotspot-bin-8'
$ ls ~/.nix-profile/lib/jvm
adoptopenjdk-hotspot-bin-11.0.19
```

I believe that this is also useful with `nix-shell`. Consider the following `shell.nix` placed at the root of nixpkgs:

```nix
let
  pkgs = import ./default.nix {};
  env = pkgs.buildEnv {
    name = "development";
    paths = with pkgs; [
      (adoptopenjdk-hotspot-bin-8  // { meta.priority = 6; })
      (adoptopenjdk-hotspot-bin-11 // { meta.priority = 5; })
    ];
  };
in
pkgs.mkShellNoCC {
  packages = [ env ];
  shellHook = ''
    echo "Your JVMs are in '${env}/lib/jvm' check it out:"
    ls -o ${env}/lib/jvm
  '';
}
```

This gives you:
```
$ nix-shell
Your JVMs are in '/nix/store/wn8c7mvnrlw83gsm6laq24haq94xp1b1-development/lib/jvm' check it out:
total 8
lrwxrwxrwx 3 root 119 Jan  1  1970 adoptopenjdk-hotspot-bin-11.0.19 -> /nix/store/yd3x5x25k66byrwrl6qq7z3caqqqips0-adoptopenjdk-hotspot-bin-11.0.19/lib/jvm/adoptopenjdk-hotspot-bin-11.0.19
lrwxrwxrwx 3 root 119 Jan  1  1970 adoptopenjdk-hotspot-bin-8.0.372 -> /nix/store/4q4d79yp3sj9310kcxajh6y7gyjg5j4q-adoptopenjdk-hotspot-bin-8.0.372/lib/jvm/adoptopenjdk-hotspot-bin-8.0.372
```

> Having let this simmer for a while, I think I would prefer the approach of having each JDK contribute itself to a `JAVA_HOMES` environment variable (similar to how it sets the `JAVA_HOME`, but allowing multiple values).

I know that this is your preferred approach, I have linked https://github.com/NixOS/nixpkgs/pull/76699 above, but I think that what I am proposing here both fits the "Nix way" (convention on derivation outputs instead of environment variables) and also the "Java ecosystem way" (crawling magic directories).
