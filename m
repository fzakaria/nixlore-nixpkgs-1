From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File collision: $out/LICENSE.txt of graalvm-ce and visualvm
Date: Thu, 03 Oct 2024 13:31:38 +0000
Message-ID: <345907.c2391431545@nixpkgs.nixlore.dev>
In-Reply-To: <345907@nixpkgs.nixlore.dev>
References: <345907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345907#issuecomment-2391431545
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> both of these really should have their licenses moved to somewhere in $out/share, or honestly, why are they there at all? isnt it usually enough that the license is marked in the derivation itself?

There are lots of files in `$out` for `graalvm-cm`. I think they should all be moved to `$out/share` instead, since having a file in the root of `$out` is strange.

```
$ find ./result/ -maxdepth 1 -type f
./result/CodeResources
./result/libjli.dylib
./result/release
./result/THIRD_PARTY_LICENSE.txt
./result/GRAALVM-README.md
./result/LICENSE.txt
```
