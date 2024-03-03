From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Sun, 03 Mar 2024 23:08:46 +0000
Message-ID: <290513.r1913144453@nixpkgs.nixlore.dev>
In-Reply-To: <290513@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#pullrequestreview-1913144453
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on my end:
```
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
libdir=/nix/store/30fbpfz01ljs3yalsahm89kwnng1mvdj-cosh-unstable-2024-02-23/lib cargo build --release
error: failed to select a version for the requirement `dirs = "^5.0"`
candidate versions found which didn't match: 4.0.0
location searched: directory source `/build/cargo-vendor-dir` (which is replacing registry `crates-io`)
required by package `cosh v0.0.1 (/build/source)`
perhaps a crate was updated and forgotten to be re-vendored?
make: *** [Makefile:17: target/release/cosh] Error 101
```

I'm guessing this is due to updating the rev without updating the corresponding lockfile.
