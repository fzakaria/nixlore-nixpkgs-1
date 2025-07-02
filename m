From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 09:49:51 +0000
Message-ID: <419604.c3027206061@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3027206061
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @GaetanLepage would you try reviewing this [PR from helix-gpt](https://github.com/NixOS/nixpkgs/pull/354767) with the sandbox? I'm checking the PR's and I don't think helix-gpt was ever tested like that, so maybe it's merged like that
> > > 
> > > 
> > > Sure:
> > > ```
> > > ❯ nom build github:NixOS/nixpkgs/df67f3f7b25a86dbc6e02399a6860e5a68410d87#helix-gpt --rebuild
> > > helix-gpt> checking outputs of '/nix/store/z8d9k6fzax1ksv7phi23g6fg8ki3clrm-helix-gpt-0.34.drv'
> > > helix-gpt> Running phase: unpackPhase
> > > helix-gpt> unpacking source archive /nix/store/jnllq92xgrbfiyfnj9q4czlqkfi0ix68-source
> > > helix-gpt> source root is source
> > > helix-gpt> Running phase: patchPhase
> > > helix-gpt> Running phase: updateAutotoolsGnuConfigScriptsPhase
> > > helix-gpt> Running phase: installPhase
> > > helix-gpt> Running phase: fixupPhase
> > > helix-gpt> shrinking RPATHs of ELF executables and libraries in /nix/store/mg7jpllxycw93p0pb9nb8q7krsybc5sm-helix-gpt-0.34
> > > helix-gpt> shrinking /nix/store/mg7jpllxycw93p0pb9nb8q7krsybc5sm-helix-gpt-0.34/bin/helix-gpt
> > > helix-gpt> checking for references to /build/ in /nix/store/mg7jpllxycw93p0pb9nb8q7krsybc5sm-helix-gpt-0.34...
> > > helix-gpt> patching script interpreter paths in /nix/store/mg7jpllxycw93p0pb9nb8q7krsybc5sm-helix-gpt-0.34
> > > helix-gpt> stripping (with command strip and flags -S -p) in  /nix/store/mg7jpllxycw93p0pb9nb8q7krsybc5sm-helix-gpt-0.34/bin
> > > ┏━ Dependency Graph:
> > > ┃ ✔ helix-gpt-0.34
> > > ┣━━━ Builds
> > > ┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 0 │ Finished at 10:24:26 after 0s
> > > ```
> > 
> > that does not seem to use sandbox as nixpkgs-review did, I was expecting the same as here (pass on native Darwin, fail on sandbox)
> 
> I don't know why `nixpkgs-review-gha` explicitly writes `(Sandbox = true)` in its report. On Linux this is the default, so I was building `helix-gpt` with the sandbox enabled.

is it the default? then I don't know what causes the hash difference, cuz I built from Linux too and it worked (at https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3023544151)
