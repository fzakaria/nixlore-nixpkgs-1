From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] protonvpn-gui: 4.4.4 -> 4.6.0
Date: Sun, 22 Sep 2024 08:59:22 +0000
Message-ID: <343204.c2366189565@nixpkgs.nixlore.dev>
In-Reply-To: <343204@nixpkgs.nixlore.dev>
References: <343204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343204#issuecomment-2366189565
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I gave it a try but could use some help here - I can see when building `local_agent_rs` with a nix-shell with `cargo` that the build-output is in `target/release/` and:
```
.rw-r--r--   959 sebtm 22 Sep 10:38   -I  liblocal_agent_rs.d
.rw-r--r--  731k sebtm 22 Sep 10:38   -I  liblocal_agent_rs.rlib
```

but when building it with nix the folder contains only the other also present data not the build artifact - maybe I'm doing something wrong here not sure:
```
dr-xr-xr-x     - root   1 Jan  1970   .fingerprint
dr-xr-xr-x     - root   1 Jan  1970   build
dr-xr-xr-x     - root   1 Jan  1970   deps
dr-xr-xr-x     - root   1 Jan  1970   examples
dr-xr-xr-x     - root   1 Jan  1970   incremental
.r--r--r--     0 root   1 Jan  1970   .cargo-lock
```
(These are also present when building with nix-shell)

Building the ".so" file for the python-bindings worked easily - prepared the code to merge them into one package I would expect that makes sense as they are in the same repo?

You can reproduce my nixpkgs-build state with `tmp_protonvpn-lad` or see the relevant changes I tried here: https://github.com/NixOS/nixpkgs/pull/343676/commits/189430f6f3d6d39634a4a3eabd5f096a0380a164
