From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Fri, 25 Oct 2024 00:49:24 +0000
Message-ID: <349555.c2436586942@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#issuecomment-2436586942
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that .NET’s build system just has `-L/usr/lib/swift` references that our awful CMake hook was obliterating and we were inadvertently working around that, and everything about our toolchain is actually working as expected with this PR. We may want to consider automatically adding `usr/lib/swift` to match the closed‐source `ld-prime` in the future, but that’s out of scope for this. It’s less than an hour late (in UTC) so hopefully this is okay to merge.
