From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/74] qgroundcontrol: 4.4.5 -> 5.1.5
Date: Sun, 15 Feb 2026 20:44:08 +0000
Message-ID: <412266.c3905157541@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266#issuecomment-3905157541
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to make some progress to a build but it segfaults on startup. It's possible to supply a pre-downloaded path to CPM and avoid the nonsense of packaging all the PX4 and mavlink stuff separately.

e.g.

```
let
  theulog = fetchFromGitHub {
    owner = "PX4";
    repo = "ulog_cpp";
    rev = "af366a91cb90a454f8840cc019ae82571cc4cef6";
    hash = "sha256-od98S0vE8elLc3yP6UDibcN3bWYDdhZTGS7ijuP6wGg=";
  };

  thegps = fetchFromGitHub {
    owner = "PX4";
    repo = "PX4-GPSDrivers";
    rev = "caf5158061bd10e79c9f042abb62c86bc6f3e7a7";
    hash = "sha256-5hVKF2AqRwcNkLcG4k8QMsMekGoJrFrZWe2HzRPz9cM=";
  };
in {
  [...]

  cmakeFlags = [
    [...]
    (lib.cmakeFeature "CPM_ulog_cpp_SOURCE" "${theulog}")
    (lib.cmakeFeature "CPM_px4-gpsdrivers_SOURCE" "${thegps}")
  ];
}
```

Also ran into a funny issue where `qmlcachegen` just sucked up gigabytes upon gigabytes of memory until it got OOM killed. Upgrading to nixpkgs master fixed that, but I had to stack on more upstream patches for Qt 6.10 support.
