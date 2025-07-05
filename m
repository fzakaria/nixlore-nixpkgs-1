From: "xeniarose" <xeniarose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: `services.nsd`: support `reload-config`/`ExecReload`
Date: Sat, 05 Jul 2025 23:23:06 +0000
Message-ID: <358412.c3040442201@nixpkgs.nixlore.dev>
In-Reply-To: <358412@nixpkgs.nixlore.dev>
References: <358412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358412#issuecomment-3040442201
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm prototyping a patch for this and here's what i have kind of working so far

- added `withSystemd` to the nsd package to enable libsystemd integration (this includes the systemd notify-reload protocol)
- set `Type=notify-reload`

with those changes, the nsd nixos test still passes and everything appears to work fine. but there's a design question that i'm running into, which is that there currently isn't really a good way i see to have `notify-reload` enabled and also have *writable* zone files that are reset to an initial state on start *and on reload*

here's my suggestion for refactoring the nsd module to address this:

the current behavior is that there is only one type of zone, which is copied from `zones.<name>.data` every time nsd is started to a writable location `/var/lib/nsd/zones`. nsd is free to write to it during its operation (eg if a zone transfer occurs and `zonefilesWrite` is enabled), but it will always be reset back to the initial version by the `ExecStartPre` script

instead of this, there should be separate logic for primary zones and secondary zones
- primary zones should be loaded directly out of the nix store (from `zones.<name>.data`), and should not be writable
- secondary zones can be initialized with data from `zones.<name>.data` once, but after that point they would not be reset again, and instead would always continue from the state of the last zone transfer. this seems like better behavior for secondary zones than the current module's behavior (which is to always reset everything all the time)

this would resolve the issue blocking my implementation of switching to `Type=notify-reload`, because now primary zone files would simply get new nix store paths (and `reload-config` would be `yes` by default) and secondary zones would not need to have any reset behavior

(also an unrelated thing on my wishlist for this module is the ability to use `$INCLUDE` in `zones.<name>.data` and be able to have the build-time validation pass even if the file referenced by the include doesn't exist in the build daemon, primarily to facilitate a use case where nsd serves a few "fixed" entries which are specified by nix config but can also serve some "variable" entries which are written to a separate file and can change during runtime, for a dynamic dns type use case)
