From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collect and add to PATH runtimeinputs of neovim plugin dependencies
Date: Fri, 01 Nov 2024 07:47:38 +0000
Message-ID: <352738.c2451452432@nixpkgs.nixlore.dev>
In-Reply-To: <352738@nixpkgs.nixlore.dev>
References: <352738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352738#issuecomment-2451452432
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess that it would correspond to `propagatedInputs`

Not strictly, because inputs are only on the PATH while in a stdenv (i.e. while building the derivation or in a devshell for the derivation); at runtime they are locked away in the nix store.

> (or `dependencies` for `python3Packages.*`).

Yeah, or `runtimeInputs` for `writeShellApplication`.

I haven't looked at the implementation for python's `dependencies` attr, but `writeShellApplication` simply prepends `lib.makeBinPath finalAttrs.runtimeInputs` to the PATH env-var, in the resulting shell script.
