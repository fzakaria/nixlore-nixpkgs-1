From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Wed, 28 Feb 2024 23:26:02 +0000
Message-ID: <292149.c1970086518@nixpkgs.nixlore.dev>
In-Reply-To: <292149@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#issuecomment-1970086518
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes on the fixes for darwin:
- Google cloud storage support: https://arrow.apache.org/docs/developers/cpp/building.html: is provided via `abseil-cpp`; however this is not yet supported for darwin: => https://github.com/apache/arrow/blob/c6f20a2348b3336f2ceff5b245e5eb10db7f8ce3/cpp/CMakeLists.txt#L705 , but also google cloud storage support is desactivated here for darwin in `arrow-cpp`: https://github.com/NixOS/nixpkgs/blob/c8e74c2f83fe12b4e5a8bd1abbc090575b0f7611/pkgs/development/libraries/arrow-cpp/default.nix#L43
- On darwin, we specifically need https://launchpad.net/intltool/ (found via error `ld: library not found for -lintl` in here https://github.com/pothosware/SoapySDR/issues/293 )
