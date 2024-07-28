From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Sun, 28 Jul 2024 07:05:18 +0000
Message-ID: <318226.c2254369677@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2254369677
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still waiting for the results on `pkgsCross.aarch64-multiplatform.glfw` (I keep getting stuck on gnutls tests; maybe I should've just used the modified cmake with glfw from master) but it's ok to merge before.

```
nix-build -E 'with import ./.{}; pkgsCross.aarch64-multiplatform.glfw.override { cmake = cmake2; extra-cmake-modules = extra-cmake-modules.override { cmake = cmake2; }; }'
```
builds on master where cmake2 is the patched cmake from this PR. `extra-cmake-modules` adds cmake to its `propogatedBuildInputs` so need to thread cmake2 in there as well or else the `addCMakeParams` gets clobbered and the wrong env var gets set. with both getting cmake2 build succeeds finding the correct `wayland-scanner` binary.
