From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 20:38:47 +0000
Message-ID: <353880.c2458109925@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458109925
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>

>[I do not have the bandwidth to maintain an eternal fork for a simple package.
](https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644329222)

FWIW, it's not as hard as it seems. You don't need the entirety of Nixpkgs forked in a separate repo, you can just import the Nixpkgs attrset as `pkgs`, and prefix the existing derivation with `pkgs`.

You'd only have nine files in the whole "fork":
- Six of them are the files being deleted in this PR.
- A `default.nix` or `flake.nix` which pulls in Nixpkgs and uses `pkgs.callPackage` to instantiate the derivations.
- A license file
- And finally, a README telling users how to import your repository in their NixOS configurations.

</del>

---

Emily has provided code examples [here](https://github.com/NixOS/nixpkgs/pull/214195#issuecomment-2457912599).
