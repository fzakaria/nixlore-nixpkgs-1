From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add -H:PageSize=64K build option on aarch64
Date: Tue, 21 Nov 2023 13:06:14 +0000
Message-ID: <268774.r1741979876@nixpkgs.nixlore.dev>
In-Reply-To: <268774@nixpkgs.nixlore.dev>
References: <268774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268774#pullrequestreview-1741979876
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have some concerns about the current implementation:
- How compatible is `nixpkgs` with Asahi in general? Are most binaries (especially the ones build from source with `stdenv`, e.g.: most programs that link to `glibc`) compatible with Asahi? Otherwise I don't see a good motivation to fix one package only, it seems that if you want to run `babashka` in Asahi it would be better to run the static binary from upstream
- Does this change brings any significant performance impact? Asahi is a really small amount of users and making the performance worse for every other user there (especially considering that most ARM systems are underpowered) seems unwisely
- If both questions above have acceptable answers, them I would prefer to fix this in `buildGraalvmNativeImage` instead. Otherwise all other Native Image binaries (e.g.: `clojure-lsp`) would still be broken in Asahi (BTW, can someone test if other Native Image binaries are broken in Asahi?)
