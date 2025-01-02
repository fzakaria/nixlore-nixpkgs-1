From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chntpw: patch to build with gcc14
Date: Thu, 02 Jan 2025 20:12:03 +0000
Message-ID: <370154.c2568314963@nixpkgs.nixlore.dev>
In-Reply-To: <370154@nixpkgs.nixlore.dev>
References: <370154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370154#issuecomment-2568314963
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's not building

Indirect failure of templ

```
Running phase: unpackPhase
unpacking source archive /nix/store/xqrqb6xb7fw2arw4jbs6wl6i30gw2am6-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/templ
Running phase: checkPhase
ok      github.com/a-h/templ/cmd/templ  0.010s
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/x87v4qhyb979169digqamcdzgdq54682-templ-0.2.793
shrinking /nix/store/x87v4qhyb979169digqamcdzgdq54682-templ-0.2.793/bin/templ
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
checking for references to /build/ in /nix/store/x87v4qhyb979169digqamcdzgdq54682-templ-0.2.793...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patching script interpreter paths in /nix/store/x87v4qhyb979169digqamcdzgdq54682-templ-0.2.793
stripping (with command strip and flags -S -p) in  /nix/store/x87v4qhyb979169digqamcdzgdq54682-templ-0.2.793/bin
```
