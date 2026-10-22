From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] qgroundcontrol: 4.4.5 -> 5.1.5
Date: Thu, 22 Oct 2026 11:55:01 +0000
Message-ID: <412266.c6340112093@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266#issuecomment-6340112093
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Pandapip1 @tpwrules, I have QGroundControl 5.1.5 building and running from nixpkgs master (Qt 6.12, GStreamer 1.28.7), and tested it against ArduCopter SITL: connects, loads terrain, flies and displays a full AUTO mission, RTL and landing.

Approach: `QGC_USE_SYSTEM_LIBS=ON` for what nixpkgs already has (zlib, xz, zstd, libarchive, GeographicLib, GStreamer); the rest (mavlink, libevents, PX4-GPSDrivers, ulog_cpp, SDL 3.4.2, libexif, shapelib…) passed to CPM as pinned local sources via `CPM_<name>_SOURCE`, as suggested above. No separate px4/uorb packages needed. Two small patches for upstream bugs in the system-libs path (CPM doesn't propagate `<name>_FOUND`; GeographicLib's config rejects the `geographiclib` package name), plus taking the `pip install` out of the MAVLink header generation. The source has to be fetched with git, since the release tarball leaves out `.github/build-config.json`.

Would you like me to open a new PR for this, or would you rather fold it into this one?

(Prepared with the help of Claude Code.)
