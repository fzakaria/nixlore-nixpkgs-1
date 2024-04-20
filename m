From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: 3.28.3 -> 3.29.0
Date: Sat, 20 Apr 2024 10:17:35 +0000
Message-ID: <298979.c2067629025@nixpkgs.nixlore.dev>
In-Reply-To: <298979@nixpkgs.nixlore.dev>
References: <298979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298979#issuecomment-2067629025
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6083fb0a158607ce76c1cc0849e89eb35d66cfa7 broke the ROCm 6.0 build, impacting a bunch of components, all with an error related to a few dependencies inside ROCm:

```
CMake Error in library/CMakeLists.txt:
  Imported target "hip::device" includes non-existent path

    "/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.
```

See for example: https://hydra.nixos.org/build/256697239/log
