From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run container jobs using `services.github-runners`
Date: Mon, 24 Feb 2025 15:18:08 +0000
Message-ID: <306373.c2678775779@nixpkgs.nixlore.dev>
In-Reply-To: <306373@nixpkgs.nixlore.dev>
References: <306373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306373#issuecomment-2678775779
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the simplest solution is to avoid any additional installations, just mount the goddamn /lib folder and ask your github key account manager why they are not able to provide a statically linked binary and why they put a dynamically linked one into an unknown container:


```
      container:
        volumes:
          # Hacks to get the mounted nodejs by github actions work as its dynamically linked
          #  https://github.com/actions/checkout/issues/334#issuecomment-716068696
          #  We could try to match the conditions in our container forever (nix-ld, .... see https://l-lin.github.io/nix/running-an-external-binary-on-NixOS),
          #  however this is complex and takes time during execution due to nixpkgs fetch and derivation calculation:
          #   - create lib folder symlink through nix path-info "nixpkgs#glibc.out" + "/lib"
          #   - create sylink through nix eval --raw "nixpkgs#stdenv.cc.bintools.dynamicLinker" inside /lib (arm64) + /lib64 (amd64)
          #   - alignment of glibc and libstdc versions
          #  A much simpler version is to mount host /lib folders, which are not used by nix and which contain libraries + ld linker.
          #  We just need and match the LD_LIBRARY_PATH according to the ldd library folders and fulfill all preconditions for execution.
          #  Hint: use / at the end due to host symlinks
          - /lib/:/lib
          - /lib64/:/lib64
      steps:
        - uses: hmarr/debug-action@v2
          env:
            # due to nodejs dynamic links
            LD_LIBRARY_PATH: /lib64:/lib
```
