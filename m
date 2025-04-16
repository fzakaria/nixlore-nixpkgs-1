From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayatana-indicator-datetime: 24.5.1 -> 25.4.0
Date: Wed, 16 Apr 2025 13:53:51 +0000
Message-ID: <399030.c2809668456@nixpkgs.nixlore.dev>
In-Reply-To: <399030@nixpkgs.nixlore.dev>
References: <399030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399030#issuecomment-2809668456
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meta.changelog`: https://github.com/AyatanaIndicators/ayatana-indicator-datetime/blob/25.4.0/ChangeLog

- Some of the dependencies are not needed anymore since we're passing [`ENABLE_LOMIRI_FEATURES`](https://github.com/AyatanaIndicators/ayatana-indicator-datetime/blob/25.4.0/CMakeLists.txt#L72-L103). Though maybe we should add an `withLomiriFeatures` option & variant of this package for non-Lomiri usecases, and only add these deps based on the value of `withLomiriFeatures`?
- Do we know *why* the tests fail after migrating to mkcal? It seems like they pass fine on Debian:
  - https://salsa.debian.org/debian-ayatana-team/ayatana-indicator-datetime/-/tree/09a29e48dfb26a592c3e10e38b0387f1c3a4b6e6/debian
  - https://buildd.debian.org/status/package.php?p=ayatana-indicator-datetime

Not seeing builds getting triggered, so:

@ofborg build ayatana-indicator-datetime ayatana-indicator-datetime.passthru.tests
@ofborg test lomiri.desktop-ayatana-indicator-datetime
