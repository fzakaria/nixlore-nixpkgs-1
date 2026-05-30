From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Sat, 30 May 2026 03:50:45 +0000
Message-ID: <360897.c4581564223@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-4581564223
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i took a look through nixpkgs with copious usage of ripgrep (might've missed things, but i *think* this is representative) to figure out the current status of things. broadly categorizing packages:

semi-clear migration paths:
- [x] `ario`: leaf package. hasn't been updated in four years. however, it doesn't actually seem to depend on libsoup at all? debian removed the dependency as well. we should just be able to get rid of it. pr: #526209
- [ ] `hqplayerd`: leaf package, does have a nixos module. looking at their home page, it looks like they just released a version with a "New in-house implementation of UPnP 2.0 AV software stack to remove Rygel dependency", which sounds to me like we might be able to drop `hqplayerd.rygel` and the `gupnp` dependency with a 6.0 update. looks to me like a potentially workable migration path (though confusing since it's a binary-only release with no obvious building documentation).
  - maintainer cc: @lovesegfault. i've taken a stab at it, and it's not going super well since i don't have a license to the software and don't have a good enough idea of what it is to make sure nothing is broken. is there a chance you'd be able to take a look?
- [ ] `pragha`: leaf. hasn't been updated in four years, but it looks like the libsoup support is optional and defaults to off in Nixpkgs, so this shouldn't be a problem. probably just need to drop the feature flag.
- [x] `spice-up`: leaf package, hasn't been updated in four years. https://github.com/Philip-Scott/Spice-up/issues/328 indicates that this may not actually use libsoup at all, though, so there's a solid chance we can remove it. pr: #526089
- [x] `surf`: has one dependent (`surf-display`). uses libsoup 2.4 for the current version. there's an open build fix pr that migrates to `libsoup_3`, among other things. pr: #508345
- [ ] `xplorer`: leaf package, broken since webgtk_4_0 was dropped. however, seems like upstream has migrated to tauri v2 since (~~along with being an "ai file explorer" though soooo~~), so i *think* this should be okay to migrate.
  - i will not do the migration, though. i took a look and it's messy, and i don't care to put in the time for vibe coded ai-powered garbage. if someone wants to put in the effort, feel free. otherwise, i don't think we're losing much if we drop.

no obvious (to me) paths forward:
- [ ] `citrix_workspace{,_25_08_10,_26_01_0}`: leaves. wrapped binary with unclear dependencies (to me), so i can't tell if libsoup is hard-required. i assume this is a package folks are actively using.
  - maintainer cc: @flacks. do you know if this libsoup 2.4 dependency is a hard requirement?
  - dropping the dependency does lead to failures with auto-patchelf. urgh.

potential drops mby (or more generally, "things i think would be fine to yeet if it comes down to it"):
- [ ] `desktop-postflop`: leaf package. hasn't been updated in three years when the developer suspended work on it.
- [ ] `fondo`: leaf package. hasn't been updated in five years (https://github.com/calo001/fondo).
- [ ] `gamehub`: leaf package. hasn't been updated in years. broken since webkitgtk_4_0 was dropped. easy drop.
- [ ] `gssdp`: only in-tree dependents are `gupnp` and `hqplayerd`, see above and below. everything else is on `gssdp_1_6`.
- [ ] `gupnp`: only in-tree dependent is `hqplayerd`, see above. everything else is on `gupnp_1_6`.
- [ ] `haskellPackages.gi-soup2`: just bindings to libsoup 2.4. not super familiar with how haskell is handled in nixpkgs but seems like the only dependents are webkitgtk 4.0 related so I don't think this should cause breakage if it and its dependents were dropped.
- [ ] `haskellPackages.spike`: seems like a one-and-a-half decade old "experimental web browser" (https://github.com/Tener/spike). looks like an easy drop.
- [x] `libchamplain`: has support for building with both libsoup 2.4 and 3. can just drop support for the former and make it non-default. pr: #525672
- [ ] `libepc`: has been archived upstream, with no changes since 2020. has one in-tree dependent:
	- `glom`: also archived upstream, no changes since 2022. yay yippee. seems fine to kill.
- [x] `libgdata`: leaf package, has been archived upstream. with no dependents, seems like an easy drop. pr: #525685
- [x] `librest`: old version requires libsoup 2.4, but all in-tree dependents already use the newer version. pr: #525816
- [ ] `mouse-actions-gui`: leaf package, broken since webkitgtk_4_0 was dropped. hasn't migrated away from tauri v1 upstream, with no response to an issue from january: https://github.com/jersou/mouse-actions/issues/95. nothing done in Nixpkgs since. seems like an okay thing to drop if necessary.
- [ ] `squirreldisk`: leaf package, hasn't been updated in three years. *has* seen fixes in nixpkgs within the last year.
- [x] `uhttpmock`: `uhttpmock` is an old version of `uhttpmock_1_0`. it has a singular in-tree dependent, `libgdata`. as above, `libgdata` has been proposed for drop anyway, so this should be an easy drop/migration to new version after that. pr: #526054

so yeah. there are a few specific packages that present issues, but broadly speaking i personally think that most of the remaining dependents are not issues. seems like we can finally pull the trigger and get rid of this properly soon :D (i'm down to do some of the actual cleanup drop work when the time comes, if we'd like to go ahead with it)
