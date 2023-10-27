From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move from zlib/minizip to zlib-ng/minizip-ng?
Date: Fri, 27 Oct 2023 09:40:06 +0000
Message-ID: <263750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263750
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zlib-ng/minizip-ng libraries optionally have a compatible API and ABI, yet implement a bunch of performance optimizations along with using code sanitizers, fuzzing and code coverage.
I suggest we should switch to them.

Fedora is considering the same and listed the benefits: [ZlibNGTransition](https://fedoraproject.org/wiki/Changes/ZlibNGTransition) and [MinizipNGTransition](https://fedoraproject.org/wiki/Changes/MinizipNGTransition)

## minizip-ng
That transition is presumably smooth: Less consumers and all of them are not concerned by the extra dependencies as they are likely on the system regardless.
Probably done quickly.

## zlib-ng
This one probably requires more effort, as the zlib derivation has a bunch of logic regarding MinGW, Darwin and static/shared libraries.
With some luck, a bunch of that is unnecessary by using CMake, but I haven't tried it yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263750
