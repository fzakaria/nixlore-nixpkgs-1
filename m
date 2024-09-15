From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Sun, 15 Sep 2024 23:29:16 +0000
Message-ID: <318210.c2351832295@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2351832295
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libstdc++.so.6 => not found` is not an issue due to the way library lookup works on Linux. Since `libMuseSamplerCoreLib.so` is an optional dependency, it is loaded with `dlopen` (in [dlib.h](https://github.com/musescore/MuseScore/blob/v4.4.1/src/framework/global/dlib.h#L42) via [libhandler.h](https://github.com/musescore/MuseScore/blob/v4.4.1/src/framework/global/dlib.h#L42)), and `man dlopen` says in particular that dependencies of such libraries are looked up in `DT_RUNPATH` directories of the **executable** that calls `dlopen`. `mscore` is a C++ application, so it also depends on `libstdc++.so.6` and its `DT_RUNPATH` contains a /nix/store directory with `libstdc++.so.6`, and when it loads `libMuseSamplerCoreLib.so`, the latter uses the same `libstdc++.so.6` from the nix store.

You can run `readelf -d $(dirname $(realpath $(which mscore)))/.mscore-wrapped` to confirm that it has `NEEDED libstdc++.so.6` and that its `RUNPATH` contains the directory where it is located (`/nix/store/*-gcc-*-lib/lib`)
