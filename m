From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] qgroundcontrol: 4.4.5 -> 5.1.5
Date: Fri, 30 Oct 2026 23:38:24 +0000
Message-ID: <412266.c6535813281@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266#issuecomment-6535813281
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pushing these! I tried building `qgroundcontrol` at 2c3db36 (x86_64-linux):

- The new dependencies build fine here: cpm-cmake, libevents, mavlink-c-library-v2, px4-gpsdrivers, ulog-cpp and xz-embedded.
- `qgroundcontrol` itself fails in `patchPhase`. It looks like the patches target the 5.0.x source tree rather than the `v5.1.5` tag the package fetches:
  - `disable-bad-message.patch` is still the one from the 5.0.2 bump; in 5.1.5 the `#ifdef` block in `QGCApplication.cc` is no longer indented (around line 322), so neither hunk applies.
  - `use-px4-gpsdrivers.patch` expects the old `src/GPS/CMakeLists.txt` (with `RTCMMavlink.cc`, `satellite_info.h`, `sensor_gps.h`...); in 5.1.5 that file was restructured (`RTCM/`, `NTRIP/` and `Driver/` subdirectories), so it fails there and in `GPSProvider.h` / `GPSRtk.h`.

Could you regenerate them against `v5.1.5`? Happy to test again whenever you push. For reference, I have a 5.1.5 derivation building and running locally (it uses nixpkgs libraries where they exist but hands the rest to CPM as pinned local sources instead of unvendoring them, so it's not suitable as-is for nixpkgs), and I can share it if any part helps.

Side note: as far as I can tell, `QGC_DISABLE_ETC_GROUP_CHECKS` isn't defined anywhere in the package, so the patch doesn't change anything unless it's passed via cmakeFlags or `NIX_CFLAGS_COMPILE`.

Assisted-by: Claude Code (Opus 5.5)
