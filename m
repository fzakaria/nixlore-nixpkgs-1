From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poptracker: init at 0.25.7
Date: Tue, 16 Jan 2024 06:00:01 +0000
Message-ID: <280039.r1822544011@nixpkgs.nixlore.dev>
In-Reply-To: <280039@nixpkgs.nixlore.dev>
References: <280039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280039#pullrequestreview-1822544011
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build [fails](https://logs.ofborg.org/?key=nixos/nixpkgs.280039&attempt_id=f0790859-1ad5-4909-aee6-0eef881a2740) with
```console
error: hash mismatch in fixed-output derivation '/nix/store/9vpykanq6wfk079pfz46bv3phmmhsv70-source.drv':
         specified: sha256-UqGEhs2AY9AKYrItmky3tcvXu/dXnnPwMXKwZ3klXcU=
            got:    sha256-wP2d8cWNg80KUyw1xPQMriNRg3UyXgKaSoJ17U5vqCE=
```

made a few comments. when using the `finalAttrs` pattern you do not need to use `rec` but when reading attributes need to do so via `finalAttrs.attrib`.

you do not need to define a buildPhase, as the default one will use make, see inline comments. you should add `VERSION=xxx` in the buildFlags array. see:
https://github.com/black-sliver/PopTracker/blob/master/.github/workflows/release.yaml for how they invoke make.

they also have tests. you should enable them. See
https://nixos.org/manual/nixpkgs/stable/#ssec-check-phase and note `checkFlags` for passing options to make.

for the install you could use their `make CONF=DIST` and then untar the tarball into $out, or don't and just do it manually as you're doing.

add `enableParallelBuilding = true;` to speed things up.
