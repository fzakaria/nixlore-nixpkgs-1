From: "scaredmushroom" <scaredmushroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.11] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Thu, 30 May 2024 11:26:13 +0000
Message-ID: <315288.c2139347488@nixpkgs.nixlore.dev>
In-Reply-To: <315288@nixpkgs.nixlore.dev>
References: <315288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315288#issuecomment-2139347488
X-GitHub-Login: scaredmushroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is due to a note thrown inside the test:
```
2024-05-28T08:00:49.1667448Z ##[warning]Difference between e67051c92aebf9acd7522dd346e3a713544d4457 and original a7441feb23f2ba370fb3ae130f51113c5c72b8f2 may warrant inspection:
2024-05-28T08:00:49.1718261Z [31m1:  a7441feb23f2 [m[33m![m[32m 1:  e67051c92aeb[m[33m jellyfin: 10.9.1 -> 10.9.3[m
2024-05-28T08:00:49.1719095Z     [7m[36m@@[m [mCommit message[m
2024-05-28T08:00:49.1719549Z      [m
2024-05-28T08:00:49.1720131Z          The `default.nix` was also formatted with `nixfmt-rfc-style` to be `RFC 166`-compliant.[m
2024-05-28T08:00:49.1720848Z      [m
2024-05-28T08:00:49.1721498Z     [7m[32m+[m[1m    (cherry picked from commit a7441feb23f2ba370fb3ae130f51113c5c72b8f2)[m
2024-05-28T08:00:49.1722271Z     [7m[32m+[m
2024-05-28T08:00:49.1732078Z       ## pkgs/servers/jellyfin/default.nix ##[m
2024-05-28T08:00:49.1732732Z     [36m @@[m
2024-05-28T08:00:49.1733050Z     [31m -{ lib[m
2024-05-28T08:00:49.1733874Z     [31m -, fetchFromGitHub[m
2024-05-28T08:00:49.1734315Z     [7m[32m+[m[1;31m-, fetchurl[m
2024-05-28T08:00:49.1734713Z     [31m -, nixosTests[m
2024-05-28T08:00:49.1735201Z     [31m -, stdenv[m
2024-05-28T08:00:49.1735614Z     [31m -, dotnetCorePackages[m
2024-05-28T08:00:49.1736207Z     [7m[36m@@[m [mpkgs/servers/jellyfin/default.nix: buildDotnetModule rec {[m
2024-05-28T08:00:49.1736907Z     [32m +      purcell[m
2024-05-28T08:00:49.1737295Z     [32m +      jojosch[m
2024-05-28T08:00:49.1737640Z     [32m +    ];[m
2024-05-28T08:00:49.1738175Z     [7m[31m-[m[2m     mainProgram = "jellyfin";[m
2024-05-28T08:00:49.1738740Z     [7m[32m+[m[1;32m+    mainProgram = "jellyfin";[m
2024-05-28T08:00:49.1739569Z           platforms = dotnet-runtime.meta.platforms;[m
2024-05-28T08:00:49.1740182Z         };[m
2024-05-28T08:00:49.1740525Z     [7m[32m+[m[1m }[m
2024-05-28T08:00:49.1741552Z Note this should not necessarily be treated as a hard fail, but a reviewer's attention should be drawn to it and github actions have no way of doing that but to raise a 'failure'
[…]
2024-05-28T08:00:50.5631838Z ##[error]Process completed with exit code 1.
2024-05-28T08:00:50.5735042Z Post job cleanup.
```
Please check for yourself by opening the details of the check and than opening the raw log (cogwheel on the right upper side > "View raw logs"), but it seems to be fine?! Dunno how to let it pass though.
