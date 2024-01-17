From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: add new dependencies for bundled enterprise modules
Date: Wed, 17 Jan 2024 16:36:06 +0000
Message-ID: <281440.c1896181719@nixpkgs.nixlore.dev>
In-Reply-To: <281440@nixpkgs.nixlore.dev>
References: <281440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281440#issuecomment-1896181719
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't believe this failure is a result of these changes.
> 
> `nix log /nix/store/nlv9px9m8vlhd0d3ckbrkzfp3yncx80v-mongodb-6.0.12.drv`
> 
> ```
> In file included from src/mongo/db/query/analyze_regex.cpp:34:
> src/mongo/util/ctype.h:75:15: error: found ‘:’ in nested-name-specifier, expected ‘::’
>    75 | enum ClassBit : uint16_t {
>       |               ^
>       |               ::
> src/mongo/util/ctype.h:75:6: error: ‘ClassBit’ has not been declared
>    75 | enum ClassBit : uint16_t {
>       |      ^~~~~~~~
> src/mongo/util/ctype.h:75:26: error: expected unqualified-id before ‘{’ token
>    75 | enum ClassBit : uint16_t {
>       |                          ^
> src/mongo/util/ctype.h:91:11: error: ‘uint16_t’ does not name a type
>    91 | constexpr uint16_t calculateClassBits(unsigned char c) {
>       |           ^~~~~~~~
> ```

Agree, it also fails on master branch.
