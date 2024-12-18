From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-oracle: init at 22
Date: Wed, 18 Dec 2024 16:07:32 +0000
Message-ID: <321026.c2551723053@nixpkgs.nixlore.dev>
In-Reply-To: <321026@nixpkgs.nixlore.dev>
References: <321026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321026#issuecomment-2551723053
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something non-deterministic about it. I'm able to build babashka on my branch, on the machine that got the encoding error before.

```
$ nix build "github:farnoy/nixpkgs?branch=oracle-graalvm#babashka" --no-substitute
1m 22.9s $ nix eval "github:farnoy/nixpkgs?branch=oracle-graalvm#babashka"«derivation /nix/store/18ikvgm7qy41vkwhjyc8zmvyhic2i28a-babashka-1.12.194.drv»
$ nix log /nix/store/18ikvgm7qy41vkwhjyc8zmvyhic2i28a-babashka-1.12.194.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/18ikvgm7qy41vkwhjyc8zmvyhic2i28a-babashka-1.12.194.drv^*'
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/rc83vlda57811c6yld7hb6f70b6z9d9s-babashka-1.12.194
checking for references to /build/ in /nix/store/rc83vlda57811c6yld7hb6f70b6z9d9s-babashka-1.12.194...
patching script interpreter paths in /nix/store/rc83vlda57811c6yld7hb6f70b6z9d9s-babashka-1.12.194
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
babashka v1.12.194
3
[1 2]
"bépo àê"
"ä\n"
#object["[Ljava.lang.Object;" 0x2c040989 "[Ljava.lang.Object;@2c040989"]
Clojure CLI version (deps.clj) 1.12.0.1479
```
