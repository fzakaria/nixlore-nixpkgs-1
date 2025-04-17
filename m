From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.11.3 -> 3.12.0
Date: Thu, 17 Apr 2025 05:28:52 +0000
Message-ID: <399385.c2811781425@nixpkgs.nixlore.dev>
In-Reply-To: <399385@nixpkgs.nixlore.dev>
References: <399385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399385#issuecomment-2811781425
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs a `.pc` file fix:

```
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/qi72rhvgi2344r68vn5gdayd1097iik1-nlohmann_json-3.12.0
checking for references to /build/ in /nix/store/qi72rhvgi2344r68vn5gdayd1097iik1-nlohmann_json-3.12.0...
patching script interpreter paths in /nix/store/qi72rhvgi2344r68vn5gdayd1097iik1-nlohmann_json-3.12.0
Broken paths found in a .pc file! /nix/store/qi72rhvgi2344r68vn5gdayd1097iik1-nlohmann_json-3.12.0/share/pkgconfig/nlohmann_json.pc
The following lines have issues (specifically '//' in paths).
2:includedir=${prefix}//nix/store/qi72rhvgi2344r68vn5gdayd1097iik1-nlohmann_json-3.12.0/include
It is very likely that paths are being joined improperly.
ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"
Please see https://github.com/NixOS/nixpkgs/issues/144170 for more details.
```
