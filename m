From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Mon, 09 Sep 2024 21:25:25 +0000
Message-ID: <340829.c2339132283@nixpkgs.nixlore.dev>
In-Reply-To: <340829@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#issuecomment-2339132283
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build Log
> 
> ```
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/44016i9mv534rmd901kwp26yyzxri78q-source
> source root is source
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> applying patch /nix/store/y3wx24vd0qnpav37mzv2005f8fms6kq3-electron-builder.patch
> patching file gui/tasks/distribution.js
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> 
> ERROR: The package-lock.json file does not exist!
> 
> package-lock.json is required to make sure that npmDepsHash doesn't change
> when packages are updated on npm.
> 
> Hint: You can copy a vendored package-lock.json file via postPatch.
> ```

Ah, yeah, I forgot to invalidate `npmDepsHash` to see if it still worked... I'll fix it soon.
