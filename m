From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 03:12:15 +0000
Message-ID: <560397.rc3942801150@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r3942801150
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906031215.ise4IFrG3ZuOSlI3DWKk7RCgiez5WpXJTV54t2OZfB8@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -259,6 +259,10 @@
>  
>  - NixOS VM tests now prefer to express durations and timeouts as `datetime.timedelta` values instead of bare numbers. Methods such as `machine.wait_until_succeeds`, `machine.sleep`, `retry`, and `polling_condition` now accept a `timedelta` (e.g., `machine.wait_for_unit("sshd.service", timeout=datetime.timedelta(minutes=1))`). Passing an `int`/`float` as seconds still works but now emits a deprecation warning. Argument names that explicitly defined units were preserved but have had `timedelta` equivalents introduced (`timeout_seconds` → `timeout`, `secs` → `duration`, `seconds_interval` → `interval`).
>  
> +- `services.suwayomi-server.dataDir` has changed to store data at the specified path rather than `${dataDir}/.local/share/Tachidesk`, as of 26.05.
> +  To migrate to the 26.05 and above behaviour, see the [Migrating the data directory](https://nixos.org/manual/nixos/unstable#module-services-suwayomi-migrating-data-directory)
> +  section of the NixOS manual.

I remember that SuperSandro2000 pointed out, that there's no info on whether this must be acted on. Might want to include that!
