From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Fri, 27 Dec 2024 15:41:53 +0000
Message-ID: <332296.c2563813840@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2563813840
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened two upstream PRs with your CMake suggestions:
* https://github.com/openthread/ot-br-posix/pull/2652
* https://github.com/openthread/ot-br-posix/pull/2653

The firewall patch is slightly less straightforward as you noted, I need to dig into that a bit more to understand it from the OTBR side before I open an issue upstream, but it seems tractable as well.

The two Home Assistant-derived patches are a bit murkier.

* https://github.com/home-assistant/addons/pull/3396
  * Desire to add channel monitor to help users find least busy channel
  * This build option means OTBR starts the monitor by default, HASS patch removes that auto-start so that it can be toggled manually
  * Desire to not have it always running is from concern over potential interference
  * Some suggestions
    * Leave as-is -> might consider bringing the patch into nixos/nixpgs, as it's trivial/one-liner
    * Disable channel monitor in NixOS builds for now -> `OPENTHREAD_CONFIG_CHANNEL_MONITOR_ENABLE`
    * Open upstream issue re: behavior - adding `OPENTHREAD_CONFIG_CHANNEL_MONITOR_AUTOSTART` or similar would be straightforward

* https://github.com/home-assistant/addons/pull/3083
  * Patch/changeset is ~1.5yo
  * First issue: uninitialized data -> upstreamed @ https://github.com/openthread/ot-br-posix/pull/1892
  * Second issue: delete/reset fabric
     * Original upstream attempt @ https://github.com/openthread/ot-br-posix/pull/1893
        * This is what we're carrying as a patch right now - "delete dataset"
     * Accepted upstream PR @  https://github.com/openthread/ot-br-posix/pull/1908
        * Revised based on upstream feedback from original approach - "Delete node"

Given that, my suggestion would be to drop the Home Assistant addon patch references entirely:
 * See above: channel monitor patch is trivial and could be "inlined" to this repo (or avoided)
 * Dataset reset is custom to Home-Assistant and will never be upstreamed, so I don't think should be in nixpkgs
